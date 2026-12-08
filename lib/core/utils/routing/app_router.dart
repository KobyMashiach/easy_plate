import 'package:flutter/widgets.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:go_router/go_router.dart';

import '../../../features/auth/presentation/pages/login_page.dart';
import '../../../features/meal_planner/presentation/pages/nutrition_dashboard_page.dart';
import '../../../features/price_book/presentation/pages/receipt_review_page.dart';
import '../../../features/price_book/presentation/pages/price_book_page.dart';
import '../../../features/price_book/presentation/pages/receipt_details_page.dart';
import '../../../features/price_book/domain/entities/receipt_entity.dart';
import '../../../features/price_book/presentation/pages/receipt_images_page.dart';
import '../../../features/auth/presentation/pages/phone_claimed_page.dart';
import '../../../features/auth/presentation/pages/phone_gate_page.dart';
import '../../../features/auth/presentation/pages/phone_verification_page.dart';
import '../../../features/auth/presentation/pages/profile_setup_page.dart';
import '../../../features/auth/presentation/pages/email_verification_page.dart';
import '../../../features/auth/presentation/pages/splash_page.dart';
import '../../../features/forum/domain/entities/forum_post_entity.dart';
import '../../../features/forum/presentation/pages/forum_thread_page.dart';
import '../../../features/more/presentation/pages/account_menu_page.dart';
import '../../../features/more/presentation/pages/sharing_management_page.dart';
import '../../../features/more/presentation/pages/support_page.dart';
import '../../../features/premium/presentation/pages/paywall_page.dart';
import '../../../features/my_recipes/domain/entities/recipe_entity.dart';
import '../../../features/my_recipes/presentation/pages/recipe_details_page.dart';
import '../../../features/my_recipes/presentation/pages/cook_mode_page.dart';
import '../../../features/assistant/presentation/pages/assistant_page.dart';
import '../../../features/my_recipes/presentation/pages/recipe_editor_page.dart';
import '../../../features/navigation/presentation/pages/main_nav_bar.dart';
import '../../../features/notifications/presentation/pages/notifications_page.dart';
import '../../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../../features/recipe_books/presentation/pages/book_viewer_page.dart';
import '../../../features/recipe_ingestion/domain/entities/ingestion_file.dart';
import '../../../features/recipe_ingestion/presentation/pages/ingestion_page.dart';
import '../../../features/recipe_ingestion/domain/bulk_import.dart';
import '../../../features/recipe_ingestion/presentation/pages/bulk_import_page.dart';
import '../../../features/settings/presentation/pages/notification_settings_page.dart';
import '../../../features/settings/presentation/pages/preferences_page.dart';
import '../../../features/settings/presentation/pages/settings_page.dart';
import '../../services/auth_session_service.dart';
import '../../services/firebase_service.dart';
import 'routing.dart';
import '../../monetization/entitlement_service.dart';
import '../../../features/more/presentation/pages/tutorial_book_page.dart';
import '../../../features/feedback/presentation/pages/support_chat_page.dart';
import '../../../features/whats_new/presentation/pages/whats_new_book_page.dart';
import '../../../features/whats_new/presentation/whats_new_service.dart';
import '../../../features/admin_dashboard/presentation/pages/admin_dashboard_page.dart';
import '../../../features/auth/presentation/pages/blocked_page.dart';
import '../../../features/auth/presentation/pages/session_gate_page.dart';
import '../../../features/household/presentation/pages/household_page.dart';
import '../../../features/whatsapp_bot/presentation/pages/whatsapp_link_page.dart';
import '../../../features/share_codes/domain/pending_share_code.dart';
import '../../../features/share_codes/presentation/pages/join_by_code_page.dart';
import '../../../features/share_codes/presentation/pages/scan_share_code_page.dart';
import '../../features/features_flags.dart';
import '../../../features/premium/domain/paywall_source.dart';
import '../../../features/more/presentation/pages/help_menu_page.dart';
import '../../../features/assistant/domain/assistant_scope.dart';
import '../../../features/settings/presentation/pages/home_widgets_page.dart';
import '../../../features/settings/presentation/pages/wake_word_page.dart';
import '../../home_widgets/home_widget_launch.dart';

/// The screen each unfinished stage owns. Everything else redirects to
/// whatever the current [AuthStage] demands.
const _stageEntryPoint = {
  AuthStage.unknown: Routing.splash,
  AuthStage.signedOut: Routing.login,
  AuthStage.needsPhone: Routing.phoneGate,
  AuthStage.needsEmailVerification: Routing.verifyEmail,
  AuthStage.needsProfile: Routing.register,
  AuthStage.phoneClaimed: Routing.phoneClaimed,
  AuthStage.needsOnboarding: Routing.onboarding,
  AuthStage.blocked: Routing.blocked,
  AuthStage.otherDevice: Routing.sessionGate,
  AuthStage.sessionExpired: Routing.sessionGate,
};

/// The gate's whole decision, as a pure function so it can be exercised
/// without a Firebase-initialised router around it.
///
/// Returns the location to redirect to, or null to let [location] through.
String? gateRedirect({required AuthStage stage, required String location}) {
  if (stage == AuthStage.ready) {
    // Nothing left to gate; the gate's own screens must not stay reachable.
    // `phoneVerify` is listed separately because it is pushed with arguments
    // rather than being a stage's entry point, so it is not in the map.
    return _stageEntryPoint.values.contains(location) ||
            location == Routing.phoneVerify
        ? Routing.home
        : null;
  }

  // The SMS code screen belongs to the signed-out stage: the user is mid
  // sign-in and must not be bounced back to the login form.
  if (stage == AuthStage.signedOut && location == Routing.phoneVerify) {
    return null;
  }

  final destination = _stageEntryPoint[stage]!;
  return location == destination ? null : destination;
}

/// A route whose feature the console gated is not entered: a deep link, a
/// push tap or a stale shortcut lands on the home screen instead — or on
/// the paywall, when the feature is Premium-only and this account is not.
/// The drawn entry points are gated where they are drawn; this is the
/// backstop for every other way in.
///
/// [lockedOpens] is for the two routes a locked (Premium-only, free account)
/// state must still reach: the paywall itself — sending a locked account to
/// the paywall from the paywall is a redirect loop — and the inbox, which
/// stays open so share invites and admin messages can be answered while
/// pushes and popups are the Premium part.
Future<String?> Function(BuildContext, GoRouterState) featureRedirect(
  FeaturesFlags feature, {
  bool lockedOpens = false,
}) => (context, state) async {
  // The verdict first: a paying account on a fresh install must not be
  // bounced on the default while its document loads. An account seen before
  // on this phone carries last run's verdict and is let through on it at
  // once; only a fresh install with nothing remembered waits, and offline
  // not for long.
  final entitlement = EntitlementService();
  if (!entitlement.hasRemembered) await entitlement.whenResolved();
  return switch (feature.access) {
    FeatureAccess.enabled => null,
    FeatureAccess.locked =>
      lockedOpens
          ? null
          : state.namedLocation(
              Routing.premium,
              queryParameters: {'from': 'locked'},
            ),
    _ => Routing.home,
  };
};

/// A route whose arguments travel in `extra` has nothing to show when it is
/// reached without them — a restored stack, a deep link to its path, a tap
/// on a stale shortcut — and the cast in its builder would take the app
/// down. Home instead; [gate] is the route's own feature gate, run only when
/// the arguments are there.
Future<String?> Function(BuildContext, GoRouterState) withExtra<T>([
  Future<String?> Function(BuildContext, GoRouterState)? gate,
]) =>
    (context, state) async =>
        state.extra is T ? await gate?.call(context, state) : Routing.home;

GoRouter buildRouter() {
  final session = AuthSessionService();

  return GoRouter(
    initialLocation: Routing.splash,
    refreshListenable: session,
    observers: [
      // Absent when Firebase failed to start; screen-view tracking is not worth
      // taking the whole router down for.
      if (FirebaseService().analytics case final analytics?)
        FirebaseAnalyticsObserver(analytics: analytics),
    ],
    redirect: (context, state) {
      // A share link is remembered before the gate can bounce it, so the
      // code survives a sign-in the link itself does not.
      PendingShareCode.capture(state.uri);
      // Same for a home-screen widget's tap.
      PendingHomeWidgetLaunch.capture(state.uri);
      return gateRedirect(
        stage: session.stage,
        location: state.matchedLocation,
      );
    },
    routes: [
      GoRoute(
        path: Routing.splash,
        name: Routing.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: Routing.shareLink,
        // Reached only once the gate let it through, so the session is
        // ready: straight to the join screen, under the home shell.
        redirect: (context, state) => state.namedLocation(
          Routing.joinCode,
          queryParameters: {
            'code':
                PendingShareCode.take() ?? state.pathParameters['code'] ?? '',
          },
        ),
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: Routing.widgetLaunch,
        // Captured above; the main screen acts on it once it is up. The
        // router itself only has to land on home.
        redirect: (context, state) => Routing.home,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: Routing.login,
        name: Routing.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: Routing.blocked,
        name: Routing.blocked,
        builder: (context, state) => const BlockedPage(),
      ),
      GoRoute(
        path: Routing.sessionGate,
        name: Routing.sessionGate,
        builder: (context, state) => const SessionGatePage(),
      ),
      GoRoute(
        path: Routing.phoneVerify,
        name: Routing.phoneVerify,
        // Reached only from the login form, with its arguments; without
        // them (a restored stack) the form is where to start again.
        redirect: (context, state) =>
            state.extra is PhoneVerificationArgs ? null : Routing.login,
        builder: (context, state) =>
            PhoneVerificationPage(args: state.extra as PhoneVerificationArgs),
      ),
      GoRoute(
        path: Routing.phoneGate,
        name: Routing.phoneGate,
        builder: (context, state) => const PhoneGatePage(),
      ),
      GoRoute(
        path: Routing.verifyEmail,
        name: Routing.verifyEmail,
        builder: (context, state) => const EmailVerificationPage(),
      ),
      GoRoute(
        path: Routing.phoneClaimed,
        name: Routing.phoneClaimed,
        builder: (context, state) => const PhoneClaimedPage(),
      ),
      GoRoute(
        path: Routing.register,
        name: Routing.register,
        builder: (context, state) => const ProfileSetupPage(),
      ),
      GoRoute(
        path: Routing.onboarding,
        name: Routing.onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: Routing.home,
        name: Routing.home,
        builder: (context, state) => const MainNavBar(),
        routes: [
          GoRoute(
            path: Routing.bookDetails,
            name: Routing.bookDetails,
            redirect: withExtra<String>(),
            builder: (context, state) =>
                BookViewerPage(bookId: state.extra as String),
          ),
          GoRoute(
            path: Routing.recipeDetails,
            name: Routing.recipeDetails,
            redirect: withExtra<RecipeDetailsArgs>(),
            builder: (context, state) {
              final args = state.extra as RecipeDetailsArgs;
              return RecipeDetailsPage(
                recipe: args.recipe,
                readOnly: args.readOnly,
              );
            },
          ),
          GoRoute(
            path: Routing.cookMode,
            name: Routing.cookMode,
            // The gate lives here, so every door into cook mode (the
            // recipe, the inbox card, a notification tap) is gated at once.
            redirect: withExtra<RecipeEntity>(
              featureRedirect(FeaturesFlags.cookMode),
            ),
            builder: (context, state) =>
                CookModePage(recipe: state.extra as RecipeEntity),
          ),
          GoRoute(
            path: Routing.assistant,
            name: Routing.assistant,
            redirect: featureRedirect(FeaturesFlags.assistant),
            // `extra` scopes the conversation to one recipe, plan or list —
            // or, from a widget, carries the first question too.
            builder: (context, state) => switch (state.extra) {
              final AssistantLaunch launch => AssistantPage(launch: launch),
              final AssistantScope scope => AssistantPage(scope: scope),
              _ => const AssistantPage(),
            },
          ),
          GoRoute(
            path: Routing.priceBook,
            name: Routing.priceBook,
            redirect: featureRedirect(FeaturesFlags.priceBook),
            builder: (context, state) => const PriceBookPage(),
          ),
          GoRoute(
            path: Routing.receiptImages,
            name: Routing.receiptImages,
            redirect: withExtra<ReceiptEntity>(
              featureRedirect(FeaturesFlags.priceBook),
            ),
            builder: (context, state) =>
                ReceiptImagesPage(receipt: state.extra as ReceiptEntity),
          ),
          GoRoute(
            path: Routing.receiptDetails,
            name: Routing.receiptDetails,
            redirect: withExtra<ReceiptEntity>(
              featureRedirect(FeaturesFlags.priceBook),
            ),
            builder: (context, state) =>
                ReceiptDetailsPage(receipt: state.extra as ReceiptEntity),
          ),
          GoRoute(
            path: Routing.receiptReview,
            name: Routing.receiptReview,
            redirect: withExtra<ReceiptReviewArgs>(
              featureRedirect(FeaturesFlags.receiptScan),
            ),
            builder: (context, state) {
              final args = state.extra as ReceiptReviewArgs;
              return ReceiptReviewPage(scan: args.scan, pages: args.pages);
            },
          ),
          GoRoute(
            path: Routing.nutritionDashboard,
            name: Routing.nutritionDashboard,
            redirect: withExtra<NutritionDashboardArgs>(
              featureRedirect(FeaturesFlags.nutrition),
            ),
            builder: (context, state) => NutritionDashboardPage(
              args: state.extra as NutritionDashboardArgs,
            ),
          ),
          GoRoute(
            path: Routing.recipeEditor,
            name: Routing.recipeEditor,
            redirect: withExtra<RecipeEntity>(),
            builder: (context, state) =>
                RecipeEditorPage(recipe: state.extra as RecipeEntity),
          ),
          GoRoute(
            path: Routing.accountMenu,
            name: Routing.accountMenu,
            builder: (context, state) => const AccountMenuPage(),
          ),
          GoRoute(
            path: Routing.settings,
            name: Routing.settings,
            builder: (context, state) => const SettingsPage(),
          ),
          GoRoute(
            path: Routing.preferences,
            name: Routing.preferences,
            builder: (context, state) => const PreferencesPage(),
          ),
          GoRoute(
            path: Routing.notificationSettings,
            name: Routing.notificationSettings,
            redirect: featureRedirect(FeaturesFlags.notifications),
            builder: (context, state) => const NotificationSettingsPage(),
          ),
          GoRoute(
            path: Routing.profileEdit,
            name: Routing.profileEdit,
            builder: (context, state) =>
                const ProfileSetupPage(isEditing: true),
          ),
          GoRoute(
            path: Routing.notifications,
            name: Routing.notifications,
            redirect: featureRedirect(
              FeaturesFlags.notifications,
              lockedOpens: true,
            ),
            builder: (context, state) => const NotificationsPage(),
          ),
          GoRoute(
            path: Routing.sharing,
            name: Routing.sharing,
            builder: (context, state) => const SharingManagementPage(),
          ),
          GoRoute(
            path: Routing.whatsappBot,
            name: Routing.whatsappBot,
            redirect: featureRedirect(FeaturesFlags.whatsappBot),
            builder: (context, state) => const WhatsappLinkPage(),
          ),
          GoRoute(
            path: Routing.household,
            name: Routing.household,
            redirect: featureRedirect(FeaturesFlags.households),
            builder: (context, state) => const HouseholdPage(),
          ),
          GoRoute(
            path: Routing.joinCode,
            name: Routing.joinCode,
            redirect: featureRedirect(FeaturesFlags.shareCodes),
            // `?code=` joins at once; absent, the screen asks for one.
            builder: (context, state) =>
                JoinByCodePage(initialCode: state.uri.queryParameters['code']),
          ),
          GoRoute(
            path: Routing.scanCode,
            name: Routing.scanCode,
            redirect: featureRedirect(FeaturesFlags.shareCodes),
            builder: (context, state) => const ScanShareCodePage(),
          ),
          GoRoute(
            path: Routing.homeWidgets,
            name: Routing.homeWidgets,
            redirect: featureRedirect(FeaturesFlags.homeWidgets),
            builder: (context, state) => const HomeWidgetsPage(),
          ),
          GoRoute(
            path: Routing.wakeWord,
            name: Routing.wakeWord,
            redirect: featureRedirect(FeaturesFlags.wakeWord),
            builder: (context, state) => const WakeWordPage(),
          ),
          GoRoute(
            path: Routing.support,
            name: Routing.support,
            builder: (context, state) => const SupportPage(),
          ),
          GoRoute(
            path: Routing.help,
            name: Routing.help,
            builder: (context, state) => const HelpMenuPage(),
          ),
          GoRoute(
            path: Routing.premium,
            name: Routing.premium,
            redirect: featureRedirect(FeaturesFlags.premium, lockedOpens: true),
            builder: (context, state) => PaywallPage(
              source: PaywallSource.parse(state.uri.queryParameters['from']),
            ),
          ),
          GoRoute(
            path: Routing.forumThread,
            name: Routing.forumThread,
            // The route carries no post id, so without the post in `extra`
            // there is nothing to load: the community list, on home.
            redirect: withExtra<ForumPostEntity>(
              featureRedirect(FeaturesFlags.forum),
            ),
            // `?reply=` names the reply to scroll to — set by a tap on a
            // reply notification, absent when opened from the list.
            builder: (context, state) => ForumThreadPage(
              post: state.extra as ForumPostEntity,
              highlightReplyId: state.uri.queryParameters['reply'],
            ),
          ),
          GoRoute(
            path: Routing.ingestion,
            name: Routing.ingestion,
            builder: (context, state) =>
                IngestionPage(launch: state.extra as IngestionLaunch?),
          ),
          // Several recipes at once: a share of many links, a WhatsApp chat
          // export, or opened empty from the add-recipe screen.
          GoRoute(
            path: Routing.bulkImport,
            name: Routing.bulkImport,
            redirect: featureRedirect(FeaturesFlags.bulkImport),
            builder: (context, state) =>
                BulkImportPage(launch: state.extra as BulkImportLaunch?),
          ),
          GoRoute(
            path: Routing.tutorial,
            name: Routing.tutorial,
            redirect: featureRedirect(FeaturesFlags.tutorialBook),
            builder: (context, state) => const TutorialBookPage(),
          ),
          GoRoute(
            path: Routing.supportChat,
            name: Routing.supportChat,
            // `extra` is the conversation id; the rules let only its writer
            // (and the administrator) read it.
            redirect: (context, state) async => state.extra is String
                ? await featureRedirect(FeaturesFlags.supportChat)(
                    context,
                    state,
                  )
                : Routing.home,
            builder: (context, state) =>
                SupportChatPage(feedbackId: state.extra! as String),
          ),
          GoRoute(
            path: Routing.whatsNew,
            name: Routing.whatsNew,
            // `extra` carries the pages; a deep link without them has no
            // book to show and lands back on home, like a hidden flag.
            redirect: (context, state) async => state.extra is WhatsNewArgs
                ? await featureRedirect(FeaturesFlags.whatsNew)(context, state)
                : Routing.home,
            builder: (context, state) =>
                WhatsNewBookPage(args: state.extra! as WhatsNewArgs),
          ),
          GoRoute(
            path: Routing.adminDashboard,
            name: Routing.adminDashboard,
            // `extra` picks the opening tab, by AdminDashboardTab index.
            builder: (context, state) => AdminDashboardPage(
              initialTab: state.extra is int ? state.extra as int : 0,
            ),
          ),
        ],
      ),
    ],
  );
}
