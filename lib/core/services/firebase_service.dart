import 'dart:async';
import 'dart:io';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../features/features_flags.dart';
import 'foreground_push_service.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

/// Background isolate entry point for FCM. Must be top level and annotated, or
/// the isolate cannot find it after tree shaking.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint('Background FCM message: ${message.messageId}');
}

/// Boots the Firebase services the app uses and holds the handles other layers
/// need. Configuration comes from `google-services.json` / `GoogleService-Info.plist`,
/// so there is no generated `firebase_options.dart` to keep in sync.
class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  FirebaseAnalytics? _analytics;
  bool _initialized = false;

  /// Null until [init] has finished. Callers on unawaited paths must cope
  /// with that rather than assume Firebase is up.
  FirebaseAnalytics? get analytics => _analytics;

  /// Remote Config keys, with the values used until the first fetch lands.
  @visibleForTesting
  static final remoteDefaults = <String, dynamic>{
    'ai_ingestion_enabled': true,
    'max_recipes_per_book': 50,
    // Defaults to production. A failed or slow fetch must never be what puts a
    // DEV marker in front of a real user; a developer briefly not seeing one is
    // the cheaper mistake.
    isProdKey: true,
    // The forced-update floor, read by AppUpdateService. Defaults to a
    // version no build can be behind, so an app that cannot reach the console
    // never decides on its own that it is out of date and locks the user out.
    // (What is *live* in the stores is asked of the store itself.)
    minimumVersionKey: '0.0.0',
    // Set once the app has an App Store listing; the numeric id is the only
    // way to link to it. Empty means "no iOS listing yet".
    iosAppStoreIdKey: '',
    // Monetisation, read by MonetizationConfig. Every ad and every daily quota
    // hangs off these, so a console change reaches users on their next resume
    // without a release.
    adsEnabledKey: true,
    // When no rewarded ad can be served (no fill, offline), the unlock is
    // granted anyway. A brand-new AdMob account fills poorly for a while, and
    // a user refused their recipe because *we* had nothing to show them is
    // the wrong person to punish.
    adsFailOpenKey: true,
    // One native card after every N feed items.
    feedAdIntervalKey: 5,
    quotaSharedFreeKey: 3,
    quotaSharedRewardedKey: 3,
    quotaAiRewardedKey: 2,
    // A free account's AI extractions per week (Sunday to Saturday), on
    // top of the daily count; 0 means no weekly ceiling.
    quotaAiRewardedWeeklyKey: 3,
    // Premium's own ceiling on AI extractions: no video, but every call is
    // paid for, so it is a bigger number rather than none.
    quotaAiPremiumKey: 10,
    // What a free account may share: recipes per calendar week, books and
    // meal plans at once. Zero disables; Premium is unlimited.
    shareFreeRecipesWeeklyKey: 5,
    shareFreeBooksKey: 2,
    shareFreePlansKey: 2,
    shareFreeListsKey: 2,
    // Shefi's replies read out by Google's cloud voice (the `speak`
    // function); false falls back to the device's own engine.
    ttsCloudEnabledKey: true,
    // How often an open app reports that it is in use (PresenceService);
    // 0 switches the report off.
    presenceHeartbeatKey: 60,
    supportPhoneKey: '972508247743',
    supportEmailKey: 'support@aieasyplate.app',
    // The administrator sees every feature on, whatever the flags say; off,
    // the administrator is an ordinary (free or Premium) account.
    adminAllFeaturesKey: false,
    // Selling Premium (UpsellService, PaywallPage). The headline variant and
    // the first-run timing are there for Firebase A/B Testing experiments.
    paywallHeadlineVariantKey: 0,
    paywallFirstRunTimingKey: 0,
    upsellRecipeMomentKey: 3,
    upsellCooldownDaysKey: 3,
    // One line of real social proof over the plans; blank hides it.
    paywallSocialProofKey: '',
    // Feature switches (`ff_*`: 0 hidden / 1 coming soon / 2 on / 3 Premium
    // only), read by FeaturesFlags. All on, as asked, so a failed fetch
    // never hides a feature.
    ...FeaturesFlags.remoteDefaults,
  };

  static const adsEnabledKey = 'ads_enabled';
  static const adsFailOpenKey = 'ads_fail_open';
  static const feedAdIntervalKey = 'ads_feed_interval';
  static const quotaSharedFreeKey = 'quota_shared_free';
  static const quotaSharedRewardedKey = 'quota_shared_rewarded';
  static const quotaAiRewardedKey = 'quota_ai_rewarded';
  static const quotaAiRewardedWeeklyKey = 'quota_ai_rewarded_weekly';
  static const quotaAiPremiumKey = 'quota_ai_premium';
  static const shareFreeRecipesWeeklyKey = 'share_free_recipes_weekly';
  static const shareFreeBooksKey = 'share_free_books_total';
  static const shareFreePlansKey = 'share_free_plans_total';
  static const shareFreeListsKey = 'share_free_lists_total';
  static const ttsCloudEnabledKey = 'tts_cloud_enabled';
  static const presenceHeartbeatKey = 'presence_heartbeat_seconds';

  /// The support page's WhatsApp number (digits, with the country code) and
  /// address, editable from the console without a release.
  static const paywallHeadlineVariantKey = 'paywall_headline_variant';
  static const paywallFirstRunTimingKey = 'paywall_first_run_timing';
  static const upsellRecipeMomentKey = 'upsell_recipe_moment';
  static const upsellCooldownDaysKey = 'upsell_cooldown_days';
  static const paywallSocialProofKey = 'paywall_social_proof';
  static const supportPhoneKey = 'support_phone';
  static const supportEmailKey = 'support_email';

  /// BOOLEAN: every feature flag reads as on for the administrator's own
  /// account (a superuser always has this). See `AdminAccess.hasAllFeatures`.
  static const adminAllFeaturesKey = 'admin_all_features';

  static const isProdKey = 'isProd';

  /// The oldest build still allowed to run. Below this the update is forced.
  static const minimumVersionKey = 'minimumVersion';

  static const iosAppStoreIdKey = 'iosAppStoreId';

  /// Whether this build is running as production, per Remote Config.
  ///
  /// A [ValueNotifier] rather than a plain getter: activated values survive a
  /// restart, so a screen that read the flag once would keep showing a stale
  /// answer after the console changed. Widgets listen and re-render when a
  /// refresh lands.
  final isProdListenable = ValueNotifier<bool>(
    remoteDefaults[isProdKey]! as bool,
  );

  bool get isProd => isProdListenable.value;

  /// Ticks once per activation, so a listener can re-read the keys it cares
  /// about without this class having to grow a notifier per key.
  final configRevision = ValueNotifier<int>(0);

  /// A string parameter, with the blank-value trap of [resolveIsProd] handled
  /// the same way: a parameter that exists in the console but carries no value
  /// comes back as an empty string and would otherwise shadow the in-app
  /// default. Blank is treated as "not configured".
  String remoteString(String key) {
    try {
      final raw = FirebaseRemoteConfig.instance.getString(key).trim();
      return raw.isEmpty ? remoteDefaults[key]! as String : raw;
    } catch (e) {
      // Firebase not up yet; the default is the honest answer.
      return remoteDefaults[key]! as String;
    }
  }

  /// A string parameter where a blank in the console means "none", not
  /// "use the default": the console's value as it is (trimmed, possibly
  /// empty) once a fetch has brought it, the in-app default before that.
  /// For the support contacts, which the console may switch off by
  /// clearing.
  String remoteStringOrBlank(String key) {
    try {
      final value = FirebaseRemoteConfig.instance.getValue(key);
      if (value.source == ValueSource.valueRemote) {
        return value.asString().trim();
      }
      return remoteDefaults[key]! as String;
    } catch (e) {
      return remoteDefaults[key]! as String;
    }
  }

  /// A boolean parameter, blank-safe the same way [remoteString] is.
  bool remoteBool(String key) {
    final fallback = remoteDefaults[key]! as bool;
    try {
      final value = FirebaseRemoteConfig.instance.getValue(key);
      return value.asString().trim().isEmpty ? fallback : value.asBool();
    } catch (e) {
      return fallback;
    }
  }

  /// An integer parameter. Blank or non-numeric falls back to the default, so
  /// a typo in the console can never set a quota to zero by accident.
  int remoteInt(String key) {
    final fallback = remoteDefaults[key]! as int;
    try {
      final raw = FirebaseRemoteConfig.instance.getString(key).trim();
      return int.tryParse(raw) ?? fallback;
    } catch (e) {
      return fallback;
    }
  }

  /// Re-fetches and activates, then republishes the flag.
  ///
  /// Called on every app entry — launch and each resume — because Remote
  /// Config caches the last activated values on disk. Without it the app can
  /// run for a whole session on a value the console has already changed, which
  /// is exactly how a DEV badge outlived the condition that produced it.
  Future<void> refreshRemoteConfig() async {
    try {
      final config = FirebaseRemoteConfig.instance;
      await config.fetchAndActivate();
      _publishFlags(config);
    } catch (e) {
      debugPrint('Remote Config refresh failed: $e');
    }
  }

  /// A parameter that exists in the console but has no value comes back as an
  /// empty string, and that still counts as a *remote* value — it shadows the
  /// in-app default. `asBool("")` is false, so a blank console parameter would
  /// mark a production build as DEV. Blank is treated as "not configured" and
  /// falls back to the default instead.
  @visibleForTesting
  static bool resolveIsProd({required String raw, required bool parsed}) =>
      raw.trim().isEmpty ? remoteDefaults[isProdKey]! as bool : parsed;

  void _publishFlags(FirebaseRemoteConfig config) {
    final value = config.getValue(isProdKey);
    final raw = value.asString();
    final resolved = resolveIsProd(raw: raw, parsed: config.getBool(isProdKey));

    // Source says where the answer came from: `valueRemote` is the console,
    // `valueStatic`/`valueDefault` mean the in-app default is in play.
    debugPrint(
      'Remote Config $isProdKey="$raw" source=${value.source.name} '
      'lastFetch=${config.lastFetchStatus.name} resolved=$resolved',
    );
    isProdListenable.value = resolved;
    configRevision.value++;
  }

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;

    await Firebase.initializeApp();
    _analytics = FirebaseAnalytics.instance;

    _wireCrashlytics();
    // Not awaited: the attestation is fetched lazily on the first paid call.
    unawaited(_activateAppCheck());
    _wireMessaging();
    // Not awaited: a slow or offline fetch must not hold up the first frame.
    unawaited(_initRemoteConfig());
  }

  /// App Check: an attestation that a call comes from this app on a real
  /// device (Play Integrity on Android, DeviceCheck on iOS), sent with every
  /// paid call by `aiProxyAuthHeader`. The server reads it according to the
  /// `app_check_mode` parameter, so activating it here refuses nothing on
  /// its own. DeviceCheck rather than App Attest: App Attest needs an
  /// entitlement and a provisioning profile that carries it. Debug builds use
  /// the debug provider (its token is printed once, for the console's list).
  Future<void> _activateAppCheck() async {
    try {
      await FirebaseAppCheck.instance.activate(
        providerAndroid: kDebugMode
            ? const AndroidDebugProvider()
            : const AndroidPlayIntegrityProvider(),
        providerApple: kDebugMode
            ? const AppleDebugProvider()
            : const AppleDeviceCheckProvider(),
      );
      await FirebaseAppCheck.instance.setTokenAutoRefreshEnabled(true);
    } catch (e) {
      debugPrint('App Check activation failed: $e');
    }
  }

  void _wireCrashlytics() {
    final crashlytics = FirebaseCrashlytics.instance;
    // Debug crashes are noise in the dashboard, and they are already visible
    // in the console.
    unawaited(crashlytics.setCrashlyticsCollectionEnabled(!kDebugMode));
    // A framework error (a build or layout failure the framework caught and
    // drew its red box for) is not a crash: non-fatal, so the crash-free
    // rate stays honest. An uncaught error below is what counts as one.
    FlutterError.onError = crashlytics.recordFlutterError;
    PlatformDispatcher.instance.onError = (error, stack) {
      crashlytics.recordError(error, stack, fatal: true);
      return true;
    };
  }

  /// Set by the app once the router exists; a tap before that is held in
  /// [_pendingTap] and delivered by [deliverPendingNotificationTap]. The
  /// argument is the push's data payload (`type`, `postId`, `replyId`, …),
  /// which is what decides where the tap lands.
  void Function(Map<String, String> data)? onNotificationOpened;
  Map<String, String>? _pendingTap;

  void _wireMessaging() {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    // iOS draws nothing for a foreground push unless told to.
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    FirebaseMessaging.onMessage.listen((message) {
      debugPrint('Foreground FCM message: ${message.notification?.title}');
      // The system draws nothing for a foreground message; we do.
      ForegroundPushService().show(message);
    });
    FirebaseMessaging.onMessageOpenedApp.listen(
      (message) => _notifyTap(_dataOf(message)),
    );
  }

  static Map<String, String> _dataOf(RemoteMessage message) => {
    for (final entry in message.data.entries) entry.key: entry.value.toString(),
  };

  void _notifyTap(Map<String, String> data) {
    final handler = onNotificationOpened;
    if (handler == null) {
      _pendingTap = data;
      return;
    }
    handler(data);
  }

  /// A push that *launched* the app is reported by `getInitialMessage`, not the
  /// stream; the app calls this once its router can navigate.
  Future<void> deliverPendingNotificationTap() async {
    try {
      final initial = await FirebaseMessaging.instance.getInitialMessage();
      final pending = initial != null ? _dataOf(initial) : _pendingTap;
      _pendingTap = null;
      if (pending != null) onNotificationOpened?.call(pending);
    } catch (e) {
      debugPrint('Initial message check failed: $e');
    }
  }

  Future<void> _initRemoteConfig() async {
    try {
      final config = FirebaseRemoteConfig.instance;
      await config.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          // Every entry to the app (launch, resume) re-fetches, so a flag
          // flipped in the console is in force on the next open. One minute
          // between fetches in release keeps a burst of resumes under
          // Firebase's own per-device throttle; the live stream below
          // covers the minutes in between.
          minimumFetchInterval: kDebugMode
              ? Duration.zero
              : const Duration(minutes: 1),
        ),
      );
      await config.setDefaults(remoteDefaults);
      await config.fetchAndActivate();
      _publishFlags(config);
      // A console edit reaches the device as it is made, instead of on the
      // next fetch (up to an hour away in a release build): the feature
      // flags are flipped from the console while testing, and a stale
      // value on the phone looks like a bug in the app.
      _configUpdates ??= config.onConfigUpdated.listen(
        (_) async {
          try {
            await config.activate();
            _publishFlags(config);
          } catch (e) {
            debugPrint('Remote Config live update failed: $e');
          }
        },
        onError: (Object e) => debugPrint('Remote Config stream failed: $e'),
      );
    } catch (e) {
      debugPrint('Remote Config unavailable: $e');
    }
  }

  StreamSubscription<RemoteConfigUpdate>? _configUpdates;

  /// Push permission is asked for only once there is a signed-in user to
  /// attach the token to — a prompt on a cold first launch has nothing to
  /// explain itself with.
  Future<String?> registerPushToken() async {
    try {
      final messaging = FirebaseMessaging.instance;
      final settings = await messaging.requestPermission();
      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        return null;
      }
      final token = await _fetchToken(messaging);
      // Printed on purpose: the token is what a test push from the Firebase
      // console needs, and copying it off a log is the quickest way to it.
      // Debug builds only — a release log is readable by other tools on the
      // phone, and the token lets anyone holding it push to this device.
      if (kDebugMode) {
        debugPrint('FCM TOKEN: $token');
      } else {
        debugPrint('FCM token registered: ${token != null}');
      }
      return token;
    } catch (e) {
      debugPrint('Push registration failed: $e');
      return null;
    }
  }

  /// This device's push token without asking for permission, or null.
  /// Bounded: a slow APNs registration must not hold up a sign-in.
  Future<String?> currentPushToken() async {
    try {
      return await _fetchToken(
        FirebaseMessaging.instance,
      ).timeout(const Duration(seconds: 6));
    } catch (_) {
      return null;
    }
  }

  /// The device's push token each time FCM rotates it mid-session. The
  /// account's saved token and its session record both name the token, so
  /// a rotation that went unrecorded left the account unreachable (no
  /// reply pushes, no release request) until its next sign-in. Empty when
  /// Firebase is not up (tests).
  Stream<String> get pushTokenRefreshes {
    try {
      return FirebaseMessaging.instance.onTokenRefresh;
    } catch (e) {
      debugPrint('Push token stream unavailable: $e');
      return const Stream.empty();
    }
  }

  /// Prints the device's current FCM token. Called whenever the main screen
  /// is reached after sign-in, so it is always in the latest log. Debug
  /// builds only, for the same reason as in [registerPushToken].
  Future<void> logPushToken() async {
    if (!kDebugMode) return;
    try {
      final token = await _fetchToken(FirebaseMessaging.instance);
      debugPrint('FCM TOKEN: $token');
    } catch (e) {
      debugPrint('FCM TOKEN unavailable: $e');
    }
  }

  /// On iOS `getToken` throws until the APNs token has arrived, and that
  /// lands asynchronously a moment after permission is granted. Wait for it
  /// (briefly) before asking FCM, instead of racing it.
  Future<String?> _fetchToken(FirebaseMessaging messaging) async {
    if (!kIsWeb && Platform.isIOS) {
      for (var attempt = 0; attempt < 10; attempt++) {
        if (await messaging.getAPNSToken() != null) break;
        await Future<void>.delayed(const Duration(milliseconds: 500));
      }
    }
    return messaging.getToken();
  }

  /// Tolerant of Firebase not being up: this runs from the auth session on an
  /// unawaited path, where a throw would surface as an unhandled async error.
  Future<void> setAnalyticsUser(String? uid) async {
    final analytics = _analytics;
    if (analytics == null) return;
    try {
      await analytics.setUserId(id: uid);
      await FirebaseCrashlytics.instance.setUserIdentifier(uid ?? '');
    } catch (e) {
      debugPrint('Analytics user update failed: $e');
    }
  }

  Future<void> logEvent(String name, [Map<String, Object>? parameters]) async =>
      _analytics?.logEvent(name: name, parameters: parameters);
}
