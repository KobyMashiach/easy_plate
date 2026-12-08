import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import 'core/services/admin_access.dart';
import 'features/admin_dashboard/presentation/pages/admin_dashboard_page.dart';
import 'core/quick_actions/quick_actions_service.dart';
import 'core/ads/ads_service.dart';
import 'core/hive/adapters_controller.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'core/logger/memory_logger.dart';
import 'core/network/ai_auth_header.dart';
import 'core/network/http_calls.dart';
import 'core/monetization/purchases_service.dart';
import 'core/monetization/trusted_clock.dart';
import 'core/main_imports/repository_providers.dart';
import 'core/services/app_update_service.dart';
import 'core/services/auth_session_service.dart';
import 'core/services/connectivity_service.dart';
import 'core/services/device_locale_store.dart';
import 'core/services/device_session_service.dart';
import 'core/services/firebase_service.dart';
import 'core/services/foreground_push_service.dart';
import 'core/services/admin_inbox_service.dart';
import 'core/services/notifications_service.dart';
import 'core/services/presence_service.dart';
import 'core/services/share_intent_service.dart';
import 'core/services/image_storage_service.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';

import 'core/monetization/monetization_config.dart';
import 'core/monetization/entitlement_service.dart';
import 'core/services/cook_session_service.dart';
import 'core/services/shopping_reminder_service.dart';
import 'core/styles/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'core/theme/text_size_controller.dart';
import 'core/theme/theme_switcher.dart';
import 'core/utils/i18n/app_language_mapper.dart';
import 'core/utils/i18n/strings.g.dart';
import 'core/utils/rebuild_everything.dart';
import 'core/utils/routing/app_router.dart';
import 'core/monetization/upsell_reminders.dart';
import 'features/premium/domain/paywall_source.dart';
import 'features/notifications/domain/notification_action.dart';
import 'features/notifications/presentation/notification_action_runner.dart';
import 'core/utils/routing/routing.dart';
import 'core/widgets/app_dialog.dart';
import 'core/widgets/update_gate.dart';
import 'core/constants/app_enums.dart';
import 'features/forum/presentation/open_forum_thread.dart';
import 'features/notifications/domain/repositories/notifications_repository.dart';
import 'features/user_profile/domain/entities/user_preferences_entity.dart';
import 'core/features/feature_gate.dart';
import 'features/recipe_ingestion/presentation/pages/ingestion_page.dart';
import 'features/recipe_ingestion/presentation/bulk_share_route.dart';
import 'features/recipe_ingestion/presentation/clipboard_link_prompt.dart';
import 'core/home_widgets/home_widgets_service.dart';
import 'core/wake_word/wake_word_service.dart';
import 'features/assistant/voice/shefi_voice_channel.dart';
import 'features/assistant/voice/shefi_voice_headless.dart';
import 'features/assistant/voice/shefi_voice_runner.dart';
import 'features/grocery_list/data/datasources/active_grocery_list_store.dart';

/// A system assistant's request with the app not running: a headless
/// engine runs this instead of [main]. Here rather than in its own file so
/// release builds keep it (only what `main.dart` reaches is compiled in).
@pragma('vm:entry-point')
Future<void> shefiVoiceMain() => runShefiVoiceHeadless();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Native code the Dart license list does not see: the on-device
  // "Hey Shefi" spotter on Android (sherpa-onnx and its model, Apache 2.0).
  LicenseRegistry.addLicense(() async* {
    yield const LicenseEntryWithLineBreaks(
      ['sherpa-onnx', 'sherpa-onnx-kws-zipformer-zh-en-3M'],
      'Copyright (c) 2022-2026 Xiaomi Corporation and the k2-fsa authors.\n\n'
      'Licensed under the Apache License, Version 2.0 (the "License"); you '
      'may not use this file except in compliance with the License. You may '
      'obtain a copy of the License at\n\n'
      '    http://www.apache.org/licenses/LICENSE-2.0\n\n'
      'Unless required by applicable law or agreed to in writing, software '
      'distributed under the License is distributed on an "AS IS" BASIS, '
      'WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or '
      'implied. See the License for the specific language governing '
      'permissions and limitations under the License.',
    );
  });
  // The cook-timer foreground service talks to the UI over this port;
  // Android only, the web engine has no isolate ports.
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    FlutterForegroundTask.initCommunicationPort();
  }
  await MemoryLogger.init();
  // Before anything that might throw, so Crashlytics captures startup failures.
  await FirebaseService().init();
  // A paid endpoint refusing a phone that was linked after the cached ID
  // token was minted gets one fresh token and one retry (HttpCalls).
  HttpCalls.refreshIdentity = refreshPhoneClaim;
  // An account the administrator switched off while it was signed in: the
  // first server call it is refused holds it on the blocked screen.
  HttpCalls.onAccountDisabled = () =>
      unawaited(AuthSessionService().accountDisabled());
  // Not awaited: nothing before the first frame reads it, it assumes online
  // until it has an answer, and its own failures are caught inside.
  unawaited(ConnectivityService().initialize());
  // Neither is awaited: consent and the first ad can take seconds, and the
  // daily quotas fall back to the device clock until the server time lands.
  unawaited(AdsService().init());
  unawaited(TrustedClock().sync());
  // Same: the store SDK is slow to start, and the account is free until it
  // says otherwise — nothing on the splash depends on it.
  unawaited(PurchasesService().init());
  // Started here, finished with the reads below: portrait has to be in force
  // before the first frame, but nothing in between waits on it.
  final portrait = SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  await Hive.initFlutter();
  await AdaptersController.registerAdapters();
  // Four independent reads — the theme (before the first frame, so the
  // splash is already in the chosen theme), the images directory (so
  // ClayImage can build paths synchronously; the listing comes after the
  // first frame), the update
  // verdict (after Hive, which holds the skipped-version record, and after
  // Firebase, so it sees whatever Remote Config had activated on the
  // previous run) and the device language — run together rather than one
  // after another: each is a platform channel or a disk read, and the
  // first frame waited on the sum of them.
  final (_, _, _, _, _, deviceLanguage) = await (
    portrait,
    ThemeController().init(),
    TextSizeController().init(),
    ImageStorageService().init(),
    AppUpdateService().init(),
    // Preferences are stored per account, so they cannot be read until
    // auth resolves. Until then the gate shows the splash and the login in
    // whatever language was last chosen on this device, falling back to
    // the device locale the first time.
    DeviceLocaleStore().read(),
  ).wait;
  if (deviceLanguage != null) {
    await LocaleSettings.setLocale(deviceLanguage.locale);
  } else {
    await LocaleSettings.useDeviceLocale();
  }

  // Strings are read through slang's global `t`, which nothing subscribes
  // to: a page kept alive under the router, or a tab in the IndexedStack,
  // kept its old labels after a switch — an English title over a Hebrew
  // page. Every locale change, whoever makes it, sweeps the tree.
  LocaleSettings.getLocaleStream().listen((_) {
    WidgetsBinding.instance.addPostFrameCallback((_) => rebuildEverything());
  });

  // The app icon's shortcuts: bound before the first frame, so the tap
  // that launched the app is not missed.
  QuickActionsService().bind();

  // The images directory is listed once the app is on screen: its cost
  // grows with every photo, and until it lands each unseen name is checked
  // on its own (ClayImage waits for that answer rather than showing a gap).
  WidgetsBinding.instance.addPostFrameCallback(
    (_) => unawaited(ImageStorageService().listDirectory()),
  );

  runApp(
    TranslationProvider(
      child: MultiRepositoryProvider(
        providers: buildRepositoryProviders(),
        // The session has to be bound from inside the provider tree, since it
        // needs the same repository instances the rest of the app reads.
        child: Builder(
          builder: (context) {
            final auth = context.read<AuthRepository>();
            // Rebuilt on every locale change, which is when Firebase's SMS and
            // email templates need re-pointing at the new language.
            auth.setLanguage(LocaleSettings.currentLocale.languageCode);
            AuthSessionService().bind(
              auth: auth,
              profiles: context.read(),
              preferences: context.read(),
              notifications: context.read(),
              feedback: context.read(),
              // Both only for the shared-recipe refresh below; the session
              // needs them because it is what knows when an account becomes
              // active, and on which uid.
              sharing: context.read(),
              recipes: context.read(),
              containers: context.read(),
              onPreferencesLoaded: _applyPreferences,
            );
            return const EasyPlateApp();
          },
        ),
      ),
    ),
  );
}

/// Runs each time an account's preferences are read: on sign-in, and again
/// after settings change them.
Future<void> _applyPreferences(UserPreferencesEntity preferences) async {
  await LocaleSettings.setLocale(preferences.language.locale);

  // Only after onboarding — asking for notification permission before the user
  // has picked a shopping day has nothing to schedule and no context to explain.
  if (preferences.onboardingComplete) {
    await ShoppingReminderService().scheduleForShoppingDays(
      preferences.shoppingDays,
      slots: preferences.shoppingReminderSlots,
    );
  }
}

class EasyPlateApp extends StatefulWidget {
  const EasyPlateApp({super.key});

  @override
  State<EasyPlateApp> createState() => _EasyPlateAppState();
}

class _EasyPlateAppState extends State<EasyPlateApp>
    with WidgetsBindingObserver {
  late final _router = buildRouter();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // A tapped push lands where it points — a thread, or the inbox —
    // whether the app was already running or was launched by the tap.
    FirebaseService().onNotificationOpened = _openFromPush;
    AuthSessionService().addListener(_onSessionChanged);
    FirebaseService().deliverPendingNotificationTap();
    // A push while the app is open becomes the app's own popup, with a way
    // into the inbox — the system tray stays quiet.
    ForegroundPushService().latest.addListener(_onForegroundPush);
    // A recording, a PDF or a link shared in from another app opens the
    // ingestion screen on it.
    ShareIntentService().latest.addListener(_onShared);
    // Several recipes in one share (many links, a chat export) take the
    // same listener; _onShared hands them to the bulk import screen.
    ShareIntentService().latestBulk.addListener(_onShared);
    ShareIntentService().bind();
    // A tap on a cook-mode timer notification lands back on the step.
    CookSessionService().openCookMode = (recipe) =>
        _router.pushNamed(Routing.cookMode, extra: recipe);
    // The plan or the console flags changing must re-decide the reminders:
    // a new subscriber gets them at once, a lapsed one loses them.
    EntitlementService().addListener(_reapplyReminders);
    FirebaseService().configRevision.addListener(_reapplyReminders);
    // The Premium reminders: a tap opens the paywall; a subscriber, a
    // hidden flag or announcements switched off clears what is pending.
    UpsellReminders.pendingTap.addListener(_openPaywallFromReminder);
    AuthSessionService().preferencesListenable.addListener(_reconcileUpsell);
    // Another device asked this one to sign out.
    AuthSessionService().releaseRequest.addListener(_onReleaseRequest);
    // A cooking left mid-way by the previous run (back out of the app, a
    // process Android reclaimed) comes back with its timers.
    AuthSessionService().addListener(_restoreCookSession);
    _restoreCookSession();
    // The home-screen widgets: fed from the same repositories the tabs
    // read, and what they wrote while the app was away is applied.
    HomeWidgetsService().bind(
      groceries: context.read(),
      plans: context.read(),
      recipes: context.read(),
      sharing: context.read(),
      activeList: HiveActiveGroceryListStore.instance,
    );
    // "Hey Shefi": the native listener, started and stopped by the
    // session, the flags, the user's switch and the app's lifecycle.
    unawaited(WakeWordService().bind());
    // Siri (and later Gemini) asking Shefi while this engine is alive.
    ShefiVoiceChannel.bind(
      ShefiVoiceRunner(
        recipes: context.read(),
        books: context.read(),
        plans: context.read(),
        groceries: context.read(),
        activeList: HiveActiveGroceryListStore.instance,
        ingestion: context.read(),
        preferences: context.read(),
        feedback: context.read(),
        sharing: context.read(),
        recipeSharing: context.read(),
      ),
    );
  }

  Future<void> _onReleaseRequest() async {
    final session = AuthSessionService();
    final request = session.releaseRequest.value;
    final context = _router.routerDelegate.navigatorKey.currentContext;
    if (request == null || context == null) return;
    session.releaseRequest.value = null;
    final platform = switch (request.platform) {
      'ios' || 'macos' => t.auth.platformIos,
      'android' => t.auth.platformAndroid,
      _ => t.auth.platformOther,
    };
    final auth = context.read<AuthRepository>();
    final leave = await AppDialog.warning(
      title: t.auth.sessionReleaseTitle,
      message: t.auth.sessionReleaseBody(platform: platform),
      icon: Icons.devices_other_rounded,
      confirmLabel: t.auth.sessionReleaseConfirm,
      cancelLabel: t.auth.sessionReleaseStay,
    ).show(context);
    if (leave == true) {
      await auth.signOut();
    } else {
      await DeviceSessionService().declineRelease();
    }
  }

  /// The service itself skips a reschedule that would change nothing.
  void _reconcileUpsell() => unawaited(UpsellReminders().reconcile());

  /// A tapped Premium reminder, once there is a signed-in home under it.
  void _openPaywallFromReminder() {
    if (!UpsellReminders.pendingTap.value) return;
    if (AuthSessionService().stage != AuthStage.ready) return;
    UpsellReminders.pendingTap.value = false;
    if (!FeaturesFlags.premium.isEnabled || EntitlementService().isPremium) {
      return;
    }
    unawaited(
      _router.pushNamed(
        Routing.premium,
        queryParameters: {'from': PaywallSource.nudge.name},
      ),
    );
  }

  void _reapplyReminders() {
    _reconcileUpsell();
    final preferences = AuthSessionService().preferencesListenable.value;
    if (preferences == null || !preferences.onboardingComplete) return;
    unawaited(
      ShoppingReminderService().scheduleForShoppingDays(
        preferences.shoppingDays,
        slots: preferences.shoppingReminderSlots,
      ),
    );
  }

  void _restoreCookSession() {
    if (AuthSessionService().user == null) return;
    unawaited(CookSessionService().restore());
  }

  @override
  void dispose() {
    EntitlementService().removeListener(_reapplyReminders);
    UpsellReminders.pendingTap.removeListener(_openPaywallFromReminder);
    AuthSessionService().preferencesListenable.removeListener(
      _reconcileUpsell,
    );
    FirebaseService().configRevision.removeListener(_reapplyReminders);
    AuthSessionService().releaseRequest.removeListener(_onReleaseRequest);
    AuthSessionService().removeListener(_restoreCookSession);
    ShareIntentService().latest.removeListener(_onShared);
    ShareIntentService().latestBulk.removeListener(_onShared);
    ForegroundPushService().latest.removeListener(_onForegroundPush);
    AuthSessionService().removeListener(_onSessionChanged);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// A tap on a push arriving before the session is ready — the app was
  /// closed — is held until it is, then lands where it points on top of
  /// the home screen the gate has just shown.
  Map<String, String>? _pendingPush;

  void _openFromPush(Map<String, String> data) {
    // A release request is shown by the session listener, from the record.
    if (data['type'] == 'session_release') return;
    if (AuthSessionService().stage == AuthStage.ready) {
      _navigateForPush(data);
    } else {
      _pendingPush = data;
    }
  }

  /// Whether the last session change found the session ready, so the
  /// clipboard prompt runs once per arrival at ready, not on every change.
  bool _wasReady = false;

  void _onSessionChanged() {
    final ready = AuthSessionService().stage == AuthStage.ready;
    // The clipboard link prompt on a cold start: once signed in, a beat
    // after the gate's redirect to /home. Resumes ask it themselves.
    if (ready && !_wasReady) {
      Future.delayed(const Duration(milliseconds: 1200), () {
        if (mounted) unawaited(ClipboardLinkPrompt.check(_router));
      });
    }
    _wasReady = ready;
    if (!ready) return;
    _openPaywallFromReminder();
    final pending = _pendingPush;
    if (pending != null) {
      _pendingPush = null;
      // A beat later than the gate's own redirect to /home, so the target is
      // pushed over it rather than replaced by it.
      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) _navigateForPush(pending);
      });
    }
    if (ShareIntentService().hasPending) {
      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) _onShared();
      });
    }
  }

  /// A share lands on the ingestion screen, prefilled, as soon as there is
  /// a signed-in session to receive it; before that it waits in the service
  /// and [_onSessionChanged] delivers it.
  void _onShared() {
    // Several recipes in one share go to the bulk import screen (or, with
    // it switched off, back through the single path below).
    if (AuthSessionService().stage == AuthStage.ready &&
        deliverBulkShare(_router)) {
      return;
    }
    final service = ShareIntentService();
    final launch = service.latest.value;
    if (launch == null || AuthSessionService().stage != AuthStage.ready) {
      return;
    }
    // Switched off in the console: the share is dropped, not held for a
    // form that will never open. The same for the channel the payload maps
    // to (a video link with video import off): opening the form on another
    // channel would lose or misread what was shared.
    final channel = launch.channel;
    final channelFlag = channel == null ? null : channelFeature(channel);
    if (!FeaturesFlags.shareIn.isEnabled ||
        (channelFlag != null && !channelFlag.isEnabled)) {
      service.clear();
      final context = _router.routerDelegate.navigatorKey.currentContext;
      if (context != null) {
        explainAccess(context, channelFlag ?? FeaturesFlags.shareIn);
      }
      return;
    }
    // A form already on screen takes the share into itself: the user went
    // back to WhatsApp for one more voice note, not for a new recipe.
    if (service.hasOpenForm) return;
    service.clear();
    _router.pushNamed(Routing.ingestion, extra: launch);
  }

  /// Where a push's payload points: a forum reply opens its thread on the
  /// reply itself; everything else opens the inbox, where the item can be
  /// acted on. The inbox item the push mirrors is marked read on the way,
  /// so the bell does not keep counting something already seen.
  Future<void> _navigateForPush(Map<String, String> data) async {
    // A console message that says where it leads goes there — the
    // paywall, a screen or a link — whatever the inbox's own gate says.
    final action = _pushAction(data);
    if (action != null) {
      _markPushRead(
        _router.routerDelegate.navigatorKey.currentContext,
        data['notificationId'],
      );
      await runNotificationAction(_router, action);
      return;
    }
    if (!FeaturesFlags.notifications.isEnabled) return;
    final context = _router.routerDelegate.navigatorKey.currentContext;
    _markPushRead(context, data['notificationId']);
    final postId = data['postId'];
    if (context != null &&
        data['type'] == AppNotificationType.forumReply.name &&
        postId != null &&
        postId.isNotEmpty) {
      final opened = await openForumThread(
        context,
        postId: postId,
        replyId: data['replyId'],
      );
      if (opened) return;
    }
    // An administrator's ticket opens the dashboard's tickets tab (the
    // dashboard itself shows nothing to anyone else).
    if (data['type'] == AppNotificationType.adminTicket.name &&
        AdminAccess.isAdmin) {
      _router.pushNamed(
        Routing.adminDashboard,
        extra: AdminDashboardTab.tickets.index,
      );
      return;
    }
    _router.pushNamed(Routing.notifications);
  }

  void _markPushRead(BuildContext? context, String? notificationId) {
    final uid = AuthSessionService().user?.uid;
    if (context == null || uid == null) return;
    if (notificationId == null || notificationId.isEmpty) return;
    unawaited(
      context
          .read<NotificationsRepository>()
          .markRead(uid, notificationId)
          .catchError(
            (Object e) => debugPrint('Mark push read failed: $e'),
          ),
    );
  }

  /// The account's own choices decide whether a push that arrived while
  /// the app is open becomes a popup. The server already honours them
  /// before sending, so this catches only the push that was in flight
  /// when a switch went off — and the popup switch itself.
  /// The action an administrator's push carries, when actions are on.
  NotificationAction? _pushAction(Map<String, String> data) {
    if (data['type'] != AppNotificationType.adminMessage.name) return null;
    if (!notificationActionsEnabled) return null;
    return NotificationAction.fromMap(data);
  }

  bool _wantsPopup(PushBanner push) {
    if (push.data['type'] == 'session_release') return false;
    // A message with an action is the console speaking to this account
    // (often a free one, about Premium): only the user's own switches
    // hold it back, not the plan gate on the inbox.
    final withAction = _pushAction(push.data) != null;
    if (!withAction && MonetizationConfig.notificationsLocked) return false;
    if (!withAction && !FeaturesFlags.notifications.isEnabled) return false;
    final preferences = AuthSessionService().preferencesListenable.value;
    if (preferences == null) return true;
    if (!preferences.foregroundPopupsEnabled) return false;
    final type = AppNotificationType.values
        .where((t) => t.name == push.data['type'])
        .firstOrNull;
    if (type == null) return true;
    return preferences.allowsAlert(
      type,
      onMyPost: push.data['onMyPost'] == 'true',
    );
  }

  Future<void> _onForegroundPush() async {
    final push = ForegroundPushService().latest.value;
    final context = _router.routerDelegate.navigatorKey.currentContext;
    if (push == null || context == null || !_wantsPopup(push)) return;
    final isThread =
        push.data['type'] == AppNotificationType.forumReply.name &&
        (push.data['postId'] ?? '').isNotEmpty;
    final action = _pushAction(push.data);
    final open = await AppDialog.info(
      title: push.title.isEmpty ? null : push.title,
      message: push.body,
      icon: Icons.notifications_active_rounded,
      confirmLabel: action != null
          ? notificationActionLabel(action)
          : isThread
          ? t.notifications.openThread
          : t.notifications.openInbox,
      cancelLabel: t.common.cancel,
    ).show(context);
    if (open == true) await _navigateForPush(push.data);
  }

  @override
  void didChangePlatformBrightness() {
    ThemeController().onPlatformBrightnessChanged();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // The console's online column: in use while in front, not while away.
    // Inactive is the brief moment of a call or the app switcher — not a
    // reason to flicker.
    // The inbox listeners follow the same switch: their queries are read
    // whole, so the first snapshot after a return closes the gap.
    switch (state) {
      case AppLifecycleState.resumed:
        PresenceService().setForeground(true);
        NotificationsService().setForeground(true);
        AdminInboxService().setForeground(true);
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        PresenceService().setForeground(false);
        NotificationsService().setForeground(false);
        AdminInboxService().setForeground(false);
      case AppLifecycleState.inactive:
        break;
    }
    // Remote Config keeps its last activated values on disk, so coming back to
    // a session that started before a console change would otherwise run on
    // stale flags for as long as the app stays alive.
    if (state == AppLifecycleState.resumed) {
      FirebaseService().refreshRemoteConfig();
      // Same reasoning, for the recipes other accounts may have edited while
      // this app was in the background.
      AuthSessionService().refreshSharedRecipes(fromResume: true);
      // And for the account's own records, which the website edits too.
      unawaited(AuthSessionService().refreshFromCloud());
      // And for the device session: a month that ran out in the background.
      AuthSessionService().checkSession();
      // And for the date: an app left open across midnight must not keep
      // charging today's openings to yesterday's allowance.
      TrustedClock().sync();
      // And for the widgets: a line added or ticked from the home screen
      // while the app was in the background.
      HomeWidgetsService().onResumed();
      // A link copied in another app: offered once, without reading the
      // clipboard until the user taps "add".
      unawaited(ClipboardLinkPrompt.check(_router));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Reading the locale through TranslationProvider rebuilds the whole app
    // when the language changes, and lets Flutter derive text direction from
    // the locale — Hebrew and Arabic get RTL, the rest LTR.
    // Rebuilt when the theme flips: the ThemeData is re-read from the palette
    // the controller just swapped in, and every widget below re-reads its
    // AppColors with it.
    return ListenableBuilder(
      listenable: ThemeController(),
      builder: (context, _) => MaterialApp.router(
        title: 'EasyPlate',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.current,
        scrollBehavior: const AppScrollBehavior(),
        routerConfig: _router,
        locale: TranslationProvider.of(context).flutterLocale,
        supportedLocales: AppLocaleUtils.supportedLocales,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        // Above the router, so a forced update outlives whatever route the
        // user is on — including one a notification tap pushed — and so the
        // theme switch can freeze the whole screen, dialogs included.
        builder: (context, child) => ListenableBuilder(
          listenable: Listenable.merge([
            TextSizeController(),
            FeaturesFlags.listenable,
          ]),
          // The phone's font-size setting is not applied: the layouts are
          // drawn for one text size, and an enlarged system font clipped
          // titles and labels across the app. The app's own text-size
          // setting (normal / large / extra large, checked against the
          // screens) is applied instead, as a fixed scaler.
          builder: (context, _) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextSizeController().scaler),
            child: ThemeSwitcher(
              child: UpdateGate(child: child ?? const SizedBox.shrink()),
            ),
          ),
        ),
      ),
    );
  }
}
