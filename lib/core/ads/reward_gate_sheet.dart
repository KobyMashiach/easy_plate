import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_text_styles.dart';
import '../features/feature_gate.dart';
import '../monetization/monetization_config.dart';
import '../monetization/upsell_offers.dart';
import '../../features/premium/domain/paywall_source.dart';
import '../utils/i18n/strings.g.dart';
import '../widgets/clay/clay.dart';
import 'rewarded_ad_service.dart';
import '../widgets/app_dialog.dart';

/// Asks the user to watch a rewarded video, plays it, and says whether the
/// unlock was earned.
///
/// True means "open it". That is the case after a completed video, and also
/// when no video could be served while `ads_fail_open` is on — see
/// [MonetizationConfig.failOpen] for why the user is not the one to refuse
/// in that case. A video closed early is a plain false, with a snackbar.
Future<bool> showRewardGateSheet(
  BuildContext context, {
  required String title,
  required String message,
}) async {
  final offerPremium = UpsellOffers.onQuota;
  if (offerPremium) PaywallAnalytics.offerShown(PaywallSource.quota);
  final result = await showModalBottomSheet<Object>(
    context: context,
    isDismissible: true,
    backgroundColor: AppColors.surfaceContainerLowest,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.md)),
    ),
    builder: (_) => _RewardGateSheet(
      title: title,
      message: message,
      offerPremium: offerPremium,
    ),
  );

  if (!context.mounted) return false;
  // "Premium instead": the paywall, and this go is not granted — a
  // purchase there lifts the gate for the next tap.
  if (identical(result, _upgrade)) {
    PaywallAnalytics.offerTaken(PaywallSource.quota);
    await openPaywall(context, from: 'quota');
    return false;
  }
  final outcome = result is RewardOutcome ? result : null;
  switch (outcome) {
    case RewardOutcome.earned:
      return true;
    case RewardOutcome.dismissed:
      _notify(context, t.ads.videoNotCompleted);
      return false;
    case RewardOutcome.unavailable:
      if (MonetizationConfig.failOpen) return true;
      _notify(context, t.ads.videoUnavailable);
      return false;
    case null:
      return false;
  }
}

/// What the sheet pops with when the user picks Premium over the video.
const _upgrade = Object();

void _notify(BuildContext context, String message) {
  AppDialog.warning(message: message).notify(context);
}

class _RewardGateSheet extends StatefulWidget {
  final String title;
  final String message;

  /// Draws "Premium instead, no videos" under the video button.
  final bool offerPremium;

  const _RewardGateSheet({
    required this.title,
    required this.message,
    this.offerPremium = false,
  });

  @override
  State<_RewardGateSheet> createState() => _RewardGateSheetState();
}

class _RewardGateSheetState extends State<_RewardGateSheet> {
  bool _playing = false;

  Future<void> _watch() async {
    if (_playing) return;
    setState(() => _playing = true);
    final outcome = await RewardedAdService().show();
    if (!mounted) return;
    Navigator.of(context).pop(outcome);
  }

  @override
  Widget build(BuildContext context) {
    // Held while the video loads and plays: a swipe or a tap outside would
    // answer "no" to the caller while the ad still opened, and the video
    // the user then watched would earn nothing.
    return PopScope(
      canPop: !_playing,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.primaryFixed,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.play_circle_rounded,
                  size: 40,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.gutter),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: AppTextStyles.headlineMd,
              ),
              const SizedBox(height: AppSpacing.base),
              Text(
                widget.message,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMd.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              if (_playing)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  child: Column(
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        t.ads.loadingVideo,
                        style: AppTextStyles.labelMd.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                )
              else ...[
                ClayButton(
                  label: t.ads.watchVideo,
                  icon: Icons.play_arrow_rounded,
                  expanded: true,
                  onPressed: _watch,
                ),
                if (widget.offerPremium) ...[
                  const SizedBox(height: AppSpacing.sm),
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).pop(_upgrade),
                    icon: Icon(
                      Icons.workspace_premium_rounded,
                      color: AppColors.primary,
                    ),
                    label: Text(
                      t.upsell.quotaPremium,
                      style: AppTextStyles.labelMd.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.xs),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    t.common.cancel,
                    style: AppTextStyles.labelMd.copyWith(
                      color: AppColors.tertiary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
