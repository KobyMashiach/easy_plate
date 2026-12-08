import 'package:flutter/foundation.dart';

import '../../../core/services/firebase_service.dart';

/// Where the paywall was opened from: carried on the route as `?from=` and
/// on every funnel event, so the console shows which door sells.
enum PaywallSource {
  /// The account menu row, the household page, a deep link: someone went
  /// looking for it.
  menu,

  /// Once per free account, right after sign-up or on the next launch.
  firstRun,

  /// The "try Premium" sheet after a saved recipe.
  moment,

  /// A spent daily quota.
  quota,

  /// A locked (Premium-only) feature.
  locked,

  /// A tap on one of the local reminders.
  nudge,

  /// A message sent from the console whose tap opens the paywall.
  push
  ;

  static PaywallSource parse(String? raw) => values.firstWhere(
    (s) => s.name == raw,
    orElse: () => menu,
  );

  /// Opened by the app rather than asked for: drawn with a close button and
  /// a "continue for free" way out.
  bool get offered => this != menu && this != locked;
}

/// The paywall funnel as Firebase Analytics events: shown → started →
/// bought / cancelled / failed → left. Every event carries the source and
/// the headline variant, which is what an A/B experiment in the console
/// compares on.
abstract class PaywallAnalytics {
  @visibleForTesting
  static void Function(String name, Map<String, Object> params)? sink;

  static void _log(String name, Map<String, Object> params) {
    final override = sink;
    if (override != null) return override(name, params);
    FirebaseService().logEvent(name, params).catchError((Object e) {
      debugPrint('Analytics $name failed: $e');
    });
  }

  static Map<String, Object> _base(PaywallSource source) => {
    'source': source.name,
    'variant': FirebaseService().remoteInt(
      FirebaseService.paywallHeadlineVariantKey,
    ),
  };

  static void viewed(PaywallSource source, {required bool trial}) =>
      _log('paywall_view', {..._base(source), 'trial': trial ? 1 : 0});

  static void started(PaywallSource source, String productId) =>
      _log('paywall_purchase_start', {..._base(source), 'product': productId});

  static void cancelled(PaywallSource source, String productId) =>
      _log('paywall_purchase_cancel', {..._base(source), 'product': productId});

  static void failed(PaywallSource source, String productId) =>
      _log('paywall_purchase_fail', {..._base(source), 'product': productId});

  /// Also the conversion to mark in the console.
  static void purchased(
    PaywallSource source,
    String productId, {
    required bool trial,
  }) => _log('paywall_purchase', {
    ..._base(source),
    'product': productId,
    'trial': trial ? 1 : 0,
  });

  /// Left without buying; [continuedFree] is the explicit "continue for
  /// free" rather than back / close.
  static void dismissed(PaywallSource source, {required bool continuedFree}) =>
      _log('paywall_dismiss', {
        ..._base(source),
        'continued_free': continuedFree ? 1 : 0,
      });

  /// A "try Premium" offer drawn outside the paywall (the moment sheet, the
  /// quota sheet), and whether it was taken.
  static void offerShown(PaywallSource source) =>
      _log('upsell_offer_view', _base(source));
  static void offerTaken(PaywallSource source) =>
      _log('upsell_offer_tap', _base(source));
}
