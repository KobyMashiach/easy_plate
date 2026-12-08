import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce/hive.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/features/features_flags.dart';
import '../../../core/monetization/entitlement_service.dart';
import '../../../core/monetization/monetization_config.dart';
import '../../../core/monetization/purchases_service.dart';
import '../../../core/monetization/upsell_reminders.dart';
import '../../../core/services/auth_session_service.dart';
import '../../../core/services/firebase_service.dart';
import '../../../core/utils/i18n/strings.g.dart';
import '../../../core/utils/routing/routing.dart';
import '../../../core/widgets/clay/clay.dart';
import '../domain/paywall_offer.dart';
import '../domain/paywall_source.dart';

/// When the app itself offers Premium to a free account, and how often.
///
/// * The first-run paywall (`ff_paywall_first_run`): once per account —
///   right after sign-up, before the tour, or on the next launch of an
///   account that predates it. `paywall_first_run_timing` = 1 moves it to
///   the first saved recipe.
/// * The moment sheet (`ff_paywall_moments`): on the Nth saved recipe
///   (`upsell_recipe_moment`) and again at three times that, never sooner
///   than `upsell_cooldown_days` after the last offer.
///
/// Kept per account on this device; a reinstall may show the first-run
/// paywall once more, which is the cheaper mistake.
class UpsellService {
  static final UpsellService _instance = UpsellService._internal();
  factory UpsellService() => _instance;
  UpsellService._internal();

  static const _boxName = 'upsellBox';
  static const _lastOfferKey = 'lastOfferMillis';

  /// Offers of the moment sheet per account, ever.
  static const maxMoments = 2;

  @visibleForTesting
  static DateTime Function() now = DateTime.now;

  /// A first-run check already running: the home screen and a saved
  /// recipe can both ask at once.
  bool _busy = false;

  Future<Box<int>> _open() => Hive.openBox<int>(_boxName);

  bool get _sellable =>
      FeaturesFlags.premium.isEnabled && !EntitlementService().isPremium;

  int get _timing =>
      FirebaseService().remoteInt(FirebaseService.paywallFirstRunTimingKey);

  /// The opening deal this account can take on the first package — the
  /// free trial — or null when there is none (taken already, not set up in
  /// the store, or the store could not be reached).
  Future<PaywallIntro?> trial() async {
    final offering = await PurchasesService().currentOffering();
    final packages = offering?.availablePackages ?? const [];
    if (packages.isEmpty) return null;
    final offer = PaywallOffer.fromPackage(packages.first);
    final intro = offer.intro;
    if (intro == null) return null;
    final ineligible = await PurchasesService().introIneligible([
      offer.productId,
    ]);
    return ineligible.contains(offer.productId) ? null : intro;
  }

  /// The first-run paywall, if this account is due one. Returns once the
  /// paywall is closed (or at once when nothing was shown), so the caller
  /// can start the tour after it.
  ///
  /// [afterRecipe] is the call from a saved recipe, which only shows it
  /// when the console moved the first run there.
  Future<void> maybeFirstRun(
    BuildContext context, {
    bool afterRecipe = false,
  }) async {
    if (_busy) return;
    final uid = AuthSessionService().user?.uid;
    if (uid == null || !FeaturesFlags.paywallFirstRun.isEnabled) return;
    if ((_timing == 1) != afterRecipe) return;
    _busy = true;
    try {
      // A paying account on a fresh install must not see it while its
      // entitlement loads.
      await EntitlementService().whenResolved(
        timeout: const Duration(seconds: 4),
      );
      if (!_sellable || !context.mounted) return;
      final box = await _open();
      final key = '$uid.firstRun';
      if (box.get(key) != null) return;
      // No plans to show (offline, the store not set up): not spent, the
      // next launch tries again.
      final offering = await PurchasesService().currentOffering();
      if ((offering?.availablePackages ?? const []).isEmpty) return;
      if (!context.mounted) return;
      final stamp = now().millisecondsSinceEpoch;
      await box.put(key, stamp);
      await box.put(_lastOfferKey, stamp);
      if (!context.mounted) return;
      await context.pushNamed(
        Routing.premium,
        queryParameters: {'from': PaywallSource.firstRun.name},
      );
      // Passed on it: the short reminder sequence starts from here.
      if (!EntitlementService().isPremium) {
        unawaited(UpsellReminders().scheduleSequence());
      }
    } catch (e) {
      debugPrint('First-run paywall failed: $e');
    } finally {
      _busy = false;
    }
  }

  /// Called after every recipe the user saved. Decides on its own whether
  /// to offer anything.
  Future<void> onRecipeSaved(BuildContext context) async {
    final uid = AuthSessionService().user?.uid;
    if (uid == null) return;
    try {
      final box = await _open();
      final saves = (box.get('$uid.saves') ?? 0) + 1;
      await box.put('$uid.saves', saves);
      if (!context.mounted) return;
      if (_timing == 1 && box.get('$uid.firstRun') == null) {
        await maybeFirstRun(context, afterRecipe: true);
        return;
      }
      if (!FeaturesFlags.paywallMoments.isEnabled || !_sellable) return;
      final momentAt = FirebaseService().remoteInt(
        FirebaseService.upsellRecipeMomentKey,
      );
      final cooldown = Duration(
        days: FirebaseService().remoteInt(
          FirebaseService.upsellCooldownDaysKey,
        ),
      );
      if (!momentDue(
        saves: saves,
        momentAt: momentAt,
        moments: box.get('$uid.moments') ?? 0,
        lastOfferMillis: box.get(_lastOfferKey),
        cooldown: cooldown,
        now: now(),
      )) {
        return;
      }
      final trial = await this.trial();
      await box.put('$uid.moments', (box.get('$uid.moments') ?? 0) + 1);
      await box.put(_lastOfferKey, now().millisecondsSinceEpoch);
      if (!context.mounted) return;
      PaywallAnalytics.offerShown(PaywallSource.moment);
      final go = await showModalBottomSheet<bool>(
        context: context,
        backgroundColor: AppColors.surfaceContainerLowest,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.md),
          ),
        ),
        builder: (_) => _MomentSheet(saves: saves, trial: trial),
      );
      if (go != true || !context.mounted) return;
      PaywallAnalytics.offerTaken(PaywallSource.moment);
      await context.pushNamed(
        Routing.premium,
        queryParameters: {'from': PaywallSource.moment.name},
      );
    } catch (e) {
      debugPrint('Upsell moment failed: $e');
    }
  }

  /// The pacing rule on its own, for tests.
  static bool momentDue({
    required int saves,
    required int momentAt,
    required int moments,
    required int? lastOfferMillis,
    required Duration cooldown,
    required DateTime now,
  }) {
    if (momentAt <= 0 || moments >= maxMoments) return false;
    if (saves != momentAt && saves != momentAt * 3) return false;
    if (lastOfferMillis == null) return true;
    final last = DateTime.fromMillisecondsSinceEpoch(lastOfferMillis);
    return now.difference(last) >= cooldown;
  }
}

/// "You've saved N recipes — Premium does more": what Premium adds, and the
/// free trial when the account can still take it.
class _MomentSheet extends StatelessWidget {
  final int saves;
  final PaywallIntro? trial;

  const _MomentSheet({required this.saves, required this.trial});

  String get _cta {
    final intro = trial;
    if (intro == null || !intro.isFree) return t.upsell.seePlans;
    return switch (intro.unit) {
      PaywallIntroUnit.day => t.upsell.tryFreeDays(n: intro.count),
      _ => t.upsell.tryFree,
    };
  }

  @override
  Widget build(BuildContext context) {
    final aiPerDay = MonetizationConfig.limits.premiumAiExtractions;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.primaryFixed,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.workspace_premium_rounded,
                size: 40,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.gutter),
            Text(
              t.upsell.momentTitle(n: saves),
              textAlign: TextAlign.center,
              style: AppTextStyles.headlineMd,
            ),
            const SizedBox(height: AppSpacing.base),
            Text(
              t.upsell.momentBody(count: aiPerDay),
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMd.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ClayButton(
              label: _cta,
              icon: Icons.workspace_premium_rounded,
              expanded: true,
              onPressed: () => Navigator.of(context).pop(true),
            ),
            const SizedBox(height: AppSpacing.xs),
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                t.upsell.notNow,
                style: AppTextStyles.labelMd.copyWith(
                  color: AppColors.tertiary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
