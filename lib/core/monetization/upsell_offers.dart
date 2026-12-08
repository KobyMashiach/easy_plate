import 'package:flutter/material.dart';

import '../../features/premium/domain/paywall_source.dart';
import '../features/feature_gate.dart';
import '../utils/i18n/strings.g.dart';
import '../widgets/app_dialog.dart';
import 'entitlement_service.dart';

/// Where a spent daily quota offers Premium (`ff_paywall_on_quota`).
abstract class UpsellOffers {
  /// A free account, with the paywall and the quota offer both open.
  static bool get onQuota =>
      FeaturesFlags.paywallOnQuota.isEnabled &&
      FeaturesFlags.premium.isEnabled &&
      !EntitlementService().isPremium;

  /// The day's allowance is spent, videos included: the stop that used to
  /// be a bare warning, with Premium as the way on when it is offered.
  static Future<void> quotaSpent(BuildContext context, String message) async {
    if (!onQuota) {
      await AppDialog.warning(message: message).show(context);
      return;
    }
    PaywallAnalytics.offerShown(PaywallSource.quota);
    final go = await AppDialog.general(
      title: t.upsell.quotaSpentTitle,
      message: '$message\n\n${t.upsell.quotaSpentPitch}',
      icon: Icons.workspace_premium_rounded,
      confirmLabel: t.upsell.quotaSpentConfirm,
      cancelLabel: t.upsell.notNow,
    ).show(context);
    if (go != true || !context.mounted) return;
    PaywallAnalytics.offerTaken(PaywallSource.quota);
    await openPaywall(context, from: PaywallSource.quota.name);
  }
}
