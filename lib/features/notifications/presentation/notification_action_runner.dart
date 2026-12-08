import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/features/features_flags.dart';
import '../../../core/navigation/main_tabs.dart';
import '../../../core/utils/i18n/strings.g.dart';
import '../../../core/utils/routing/routing.dart';
import '../../premium/domain/paywall_source.dart';
import '../domain/notification_action.dart';

/// The button's words: what the console typed, or a plain default.
String notificationActionLabel(NotificationAction action) {
  if (action.label.isNotEmpty) return action.label;
  return switch (action.kind) {
    NotificationActionKind.paywall => t.notifications.actionPaywall,
    NotificationActionKind.screen => t.notifications.actionScreen,
    NotificationActionKind.url => t.notifications.actionUrl,
  };
}

/// Whether actions are followed at all (`ff_notification_actions`); hidden,
/// a message opens the inbox as before.
bool get notificationActionsEnabled =>
    FeaturesFlags.notificationActions.isEnabled;

/// Follows [action]. The routes keep their own gates: a Premium-only screen
/// lands a free account on the paywall, a hidden one on the home screen.
Future<void> runNotificationAction(
  GoRouter router,
  NotificationAction action,
) async {
  switch (action.kind) {
    case NotificationActionKind.paywall:
      await _paywall(router);
    case NotificationActionKind.url:
      try {
        await launchUrl(
          Uri.parse(action.target),
          mode: LaunchMode.externalApplication,
        );
      } catch (e) {
        debugPrint('Notification link failed: $e');
      }
    case NotificationActionKind.screen:
      await _screen(router, action.target);
  }
}

Future<void> _paywall(GoRouter router) async {
  if (!FeaturesFlags.premium.isEnabled) return;
  await router.pushNamed(
    Routing.premium,
    queryParameters: {'from': PaywallSource.push.name},
  );
}

Future<void> _screen(GoRouter router, String key) async {
  final tab = switch (key) {
    'recipes' => MainTabs.recipes,
    'books' => MainTabs.library,
    'mealPlans' => MainTabs.mealPlan,
    'groceries' => MainTabs.groceries,
    'community' => MainTabs.community,
    _ => null,
  };
  if (tab != null) {
    router.go(Routing.home);
    MainTabs.index.value = tab;
    return;
  }
  if (key == 'premium') return _paywall(router);
  final route = switch (key) {
    'addRecipe' => Routing.ingestion,
    'assistant' => Routing.assistant,
    'priceBook' => Routing.priceBook,
    'settings' => Routing.settings,
    'preferences' => Routing.preferences,
    'notificationSettings' => Routing.notificationSettings,
    'support' => Routing.support,
    'household' => Routing.household,
    'tutorial' => Routing.tutorial,
    'homeWidgets' => Routing.homeWidgets,
    _ => null,
  };
  if (route != null) await router.pushNamed(route);
}
