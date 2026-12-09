import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/legal_links.dart';
import '../../../../core/constants/purchases_config.dart';
import '../../../../core/monetization/entitlement_service.dart';
import '../../../household/domain/household_entity.dart';
import '../../../../core/monetization/monetization_config.dart';
import '../../../../core/monetization/purchases_service.dart';
import '../../../../core/monetization/web_billing_links.dart';
import '../../../../core/monetization/upsell_reminders.dart';
import '../../../../core/features/features_flags.dart';
import '../../../../core/services/firebase_service.dart';
import '../../domain/paywall_source.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/clay/clay.dart';
import '../../domain/paywall_offer.dart';
import '../../domain/plan_store.dart';
import '../../../../core/widgets/app_dialog.dart';

/// The one place EasyPlate sells anything: the premium subscription that
/// switches off ads and the daily quotas.
///
/// Reached from the account menu. Everything on it is required somewhere:
/// the price and billing period on the button (App Store 3.1.2), a restore
/// button (App Store 3.1.1), the auto-renewal disclosure and the two legal
/// links (both stores). Keep those when redesigning.
class PaywallPage extends StatefulWidget {
  /// The door it was opened through: drives the funnel events, and an
  /// offered paywall (first run, a moment, a quota, a reminder) gets a
  /// close button and "continue for free".
  final PaywallSource source;

  const PaywallPage({super.key, this.source = PaywallSource.menu});

  @override
  State<PaywallPage> createState() => _PaywallPageState();
}

class _PaywallPageState extends State<PaywallPage> with WidgetsBindingObserver {
  final _entitlement = EntitlementService();
  Map<String, Package> _packages = const {};
  HouseholdTier? _tier;
  List<PaywallOffer> _offers = const [];
  String? _selectedId;
  bool _loading = true;
  bool _busy = false;

  /// The store plan behind an active premium: what the switch section marks
  /// as current and what a switch replaces. Null for premium that was not
  /// bought on this account.
  ActivePlan? _active;

  /// The plan was bought in the other platform's store: this store can't
  /// switch it, and a "switch" here would sell a second subscription.
  bool _otherStore = false;

  /// Set when the store's redeem screen was opened: the purchase it makes
  /// happens outside the app, so the receipts are re-read on the way back.
  bool _awaitingRedeem = false;

  /// Funnel bookkeeping: a purchase went through on this visit, or the
  /// way out was already logged.
  bool _bought = false;
  bool _left = false;
  bool _viewLogged = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _entitlement.addListener(_onEntitlement);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _entitlement.removeListener(_onEntitlement);
    if (_viewLogged && !_bought && !_left && !_entitlement.isPremium) {
      PaywallAnalytics.dismissed(widget.source, continuedFree: false);
    }
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _awaitingRedeem) {
      _awaitingRedeem = false;
      _restore();
    }
  }

  Future<void> _redeem() async {
    String? code;
    if (Theme.of(context).platform != TargetPlatform.iOS) {
      code = await AppDialog.prompt(
        context,
        title: t.premium.redeemTitle,
        hint: t.premium.redeemHint,
        icon: Icons.confirmation_number_rounded,
        confirmLabel: t.premium.redeemConfirm,
      );
      if (code == null || !mounted) return;
    }
    _awaitingRedeem = true;
    final opened = await PurchasesService().redeemCode(code: code);
    if (!opened) {
      _awaitingRedeem = false;
      if (mounted) _hint(t.premium.unavailable);
    }
  }

  void _onEntitlement() => setState(() {});

  Future<void> _load() async {
    final offering = await PurchasesService().currentOffering();
    if (!mounted) return;
    final packages = offering?.availablePackages ?? const <Package>[];
    var offers = packages.map(PaywallOffer.fromPackage).toList();
    // An opening price is shown only to an account that can still take it.
    if (offers.any((o) => o.intro != null)) {
      final ineligible = await PurchasesService().introIneligible(
        offers.where((o) => o.intro != null).map((o) => o.productId),
      );
      offers = [
        for (final o in offers)
          ineligible.contains(o.productId) ? o.withoutIntro() : o,
      ];
    }
    final active = await PurchasesService().activePlan();
    final plan = await _planFacts();
    if (!mounted) return;
    setState(() {
      _active = active;
      _otherStore = !planReplaceableHere(plan.store, defaultTargetPlatform);
      _packages = {for (final p in packages) p.identifier: p};
      _offers = offers;
      _tier = null;
      _selectedId = PaywallOffer.defaultSelection(_visible(_offers, null));
      _loading = false;
    });
    if (!_entitlement.isPremium && !_viewLogged) {
      _viewLogged = true;
      PaywallAnalytics.viewed(
        widget.source,
        trial: offers.any((o) => o.intro?.isFree ?? false),
      );
    }
  }

  /// "Continue for free" on an offered paywall.
  void _continueFree() {
    _left = true;
    PaywallAnalytics.dismissed(widget.source, continuedFree: true);
    Navigator.of(context).maybePop();
  }

  /// The headline under test (`paywall_headline_variant`); 0 is the
  /// original.
  String? get _headline => switch (FirebaseService().remoteInt(
    FirebaseService.paywallHeadlineVariantKey,
  )) {
    1 => t.upsell.headlineB,
    2 => t.upsell.headlineC,
    _ => null,
  };

  /// Free next to Premium, from the console's live numbers: the AI
  /// allowance, ads, community recipes, and every feature the console
  /// made Premium-only right now.
  List<PaywallCompareRow> _comparison() {
    final limits = MonetizationConfig.limits;
    final ads = MonetizationConfig.adsEnabled;
    final locked = [
      for (final feature in FeaturesFlags.values)
        if (feature.value == FeatureFlagValue.premiumOnly &&
            !feature.name.startsWith('push'))
          feature,
    ];
    return [
      if (MonetizationConfig.aiGated)
        PaywallCompareRow(
          label: t.upsell.rowAi,
          free: limits.rewardedAiExtractions <= 0
              ? t.upsell.none
              : limits.rewardedAiExtractionsWeekly > 0
              ? t.upsell.perDayAndWeekWithVideo(
                  n: limits.rewardedAiExtractions,
                  w: limits.rewardedAiExtractionsWeekly,
                )
              : t.upsell.perDayWithVideo(n: limits.rewardedAiExtractions),
          premium: t.upsell.perDay(n: limits.premiumAiExtractions),
        ),
      if (ads)
        PaywallCompareRow(
          label: t.upsell.rowAds,
          free: t.upsell.adsYes,
          premium: t.upsell.adsNo,
        ),
      if (ads)
        PaywallCompareRow(
          label: t.upsell.rowShared,
          free: t.upsell.sharedFree(
            n: limits.freeSharedViews,
            m: limits.rewardedSharedViews,
          ),
          premium: t.upsell.noDailyLimit,
        ),
      for (final feature in locked.take(8))
        PaywallCompareRow(label: feature.label),
    ];
  }

  static List<PaywallOffer> _visible(
    List<PaywallOffer> offers,
    HouseholdTier? tier,
  ) => [
    for (final offer in offers)
      if (offer.tier == tier) offer,
  ];

  void _selectTier(HouseholdTier? tier) => setState(() {
    _tier = tier;
    _selectedId = PaywallOffer.defaultSelection(_visible(_offers, tier));
  });

  Future<void> _purchase() async {
    final package = _packages[_selectedId];
    if (package == null || _busy) return;
    // The store's own sheet pauses the app; a redemption sheet left open
    // earlier must not start a restore beside this purchase on resume.
    _awaitingRedeem = false;
    final lifetime = _offers
        .where((o) => o.id == _selectedId)
        .any((o) => o.isLifetime);
    // A lifetime purchase is not a plan change: it never ends the running
    // subscription, and Play refuses a change onto a one-time product.
    setState(() => _busy = true);
    final productId =
        _offers
            .where((o) => o.id == _selectedId)
            .map((o) => o.productId)
            .firstOrNull ??
        '';
    final trial = _offers
        .where((o) => o.id == _selectedId)
        .any((o) => o.intro?.isFree ?? false);
    PaywallAnalytics.started(widget.source, productId);
    try {
      // The plan as it is now, not as it was when the page opened: a
      // restore, a redeemed code or a purchase elsewhere since then would
      // otherwise sell this package beside the running one.
      final active = await PurchasesService().activePlan();
      final plan = await _planFacts();
      // Only a renewing plan of this store is replaced. One from the other
      // platform's store makes Play refuse the purchase outright, and a
      // lifetime purchase is a one-time product Play can't change from.
      final switching =
          _entitlement.isPremium &&
          active != null &&
          !lifetime &&
          plan.renewing &&
          planReplaceableHere(plan.store, defaultTargetPlatform);
      if (!mounted) return;
      final premium = await PurchasesService().purchase(
        package,
        replacing: switching ? active : null,
      );
      if (!mounted) return;
      if (premium) {
        _bought = true;
        PaywallAnalytics.purchased(widget.source, productId, trial: trial);
        // Nothing left to remind them of.
        unawaited(UpsellReminders().cancel());
        _notify(switching ? t.premium.switched : t.premium.purchased);
        // Outside the purchase's own catch: a failed read of the plan after
        // a payment that went through must not read as a failed payment.
        final active = await PurchasesService().activePlan();
        if (mounted) setState(() => _active = active);
      } else if (!switching) {
        // The store's sheet closed without a purchase: one gentle
        // reminder tomorrow, no discount.
        PaywallAnalytics.cancelled(widget.source, productId);
        unawaited(UpsellReminders().scheduleAbandoned());
      }
    } on PlatformException catch (e) {
      debugPrint('Purchase failed: $e');
      PaywallAnalytics.failed(widget.source, productId);
      if (!mounted) return;
      // Not a failure: the charge (a slow card, carrier billing) clears
      // later and premium turns on then. Saying "failed" sent people to buy
      // again.
      PurchasesErrorHelper.getErrorCode(e) ==
              PurchasesErrorCode.paymentPendingError
          ? AppDialog.info(message: t.premium.paymentPending).show(context)
          : _fail(t.premium.purchaseFailed);
    } catch (e) {
      debugPrint('Purchase failed: $e');
      PaywallAnalytics.failed(widget.source, productId);
      if (mounted) _fail(t.premium.purchaseFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// The store the active plan was bought in (null when it can't be read:
  /// not configured, offline) and whether it renews — a lifetime purchase
  /// has no expiry.
  Future<({Store? store, bool renewing})> _planFacts() async {
    try {
      final info = await Purchases.getCustomerInfo();
      final entitlement =
          info.entitlements.active[PurchasesConfig.premiumEntitlementId];
      return (
        store: entitlement?.store,
        renewing: entitlement != null && entitlement.expirationDate != null,
      );
    } catch (e) {
      debugPrint('Plan store lookup failed: $e');
      return (store: null, renewing: true);
    }
  }

  Future<void> _manage() async {
    // A web subscription is PayPlus's or Paddle's, not the store's: the website is where
    // it is changed or cancelled, and the link opens it signed in.
    if (_entitlement.fromWeb) {
      final opened = await AppDialog.busy(
        context,
        () => WebBillingLinks().open(
          lang: LocaleSettings.currentLocale.languageCode,
        ),
      );
      if (!opened && mounted) _fail(t.premium.webLinkFailed);
      return;
    }
    final opened = await AppDialog.busy(
      context,
      PurchasesService().openSubscriptionManagement,
    );
    if (!opened && mounted) _hint(t.premium.unavailable);
  }

  Future<void> _restore() async {
    // Its finally would re-enable the buttons under a purchase in flight.
    if (_busy) return;
    _awaitingRedeem = false;
    setState(() => _busy = true);
    try {
      final premium = await PurchasesService().restore();
      if (!mounted) return;
      premium ? _notify(t.premium.restored) : _hint(t.premium.nothingToRestore);
    } catch (e) {
      debugPrint('Restore failed: $e');
      if (mounted) _fail(t.premium.purchaseFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _notify(String message) =>
      AppDialog.success(message: message).notify(context);
  void _hint(String message) =>
      AppDialog.info(message: message).notify(context);
  void _fail(String message) => AppDialog.error(message: message).show(context);

  @override
  Widget build(BuildContext context) {
    final isPremium = _entitlement.isPremium;
    return PaywallView(
      headline: _headline,
      comparison: isPremium ? null : _comparison(),
      socialProof: FirebaseService().remoteStringOrBlank(
        FirebaseService.paywallSocialProofKey,
      ),
      offered: widget.source.offered,
      onContinueFree: widget.source.offered && !isPremium
          ? _continueFree
          : null,
      offers: _visible(_offers, _tier),
      tiers: PaywallOffer.tiersIn(_offers),
      tier: _tier,
      onSelectTier: _selectTier,
      selectedId: _selectedId,
      aiPerDay: MonetizationConfig.limits.premiumAiExtractions,
      isPremium: _entitlement.isPremium,
      // A household member's premium is paid by the owner, and a web
      // subscription is switched on the website: nothing to switch here.
      // A plan from the other platform's store is changed there.
      canSwitch:
          !_entitlement.inherited && !_entitlement.fromWeb && !_otherStore,
      switchNote: _entitlement.fromWeb
          ? t.premium.webManagedBody
          : _otherStore
          ? t.premium.otherStoreBody
          : null,
      currentProductId: _active,
      loading: _loading,
      busy: _busy,
      onSelect: (id) => setState(() => _selectedId = id),
      onPurchase: _purchase,
      onRestore: _restore,
      onManage: _manage,
      onRedeem: _redeem,
      onBack: () => Navigator.of(context).maybePop(),
    );
  }
}

/// The screen itself, with no store access: everything it shows comes in as
/// arguments, so it can be rendered with sample offers — the store review
/// screenshot is made that way (test/store_assets).
class PaywallView extends StatelessWidget {
  final List<PaywallOffer> offers;
  final String? selectedId;

  /// The tiers on sale (null = Pro) and the one being looked at. One
  /// entry hides the picker.
  final List<HouseholdTier?> tiers;
  final HouseholdTier? tier;
  final ValueChanged<HouseholdTier?>? onSelectTier;

  /// The premium AI allowance quoted in the benefits list — a Remote Config
  /// value, passed in so the screen stays renderable without Firebase.
  final int aiPerDay;
  final bool isPremium;

  /// A premium account may move to another package (another tier or
  /// period). False for a household member, whose plan is the owner's.
  final bool canSwitch;

  /// Why switching is not offered here, when [canSwitch] is false and the
  /// reason is not the household one (a subscription bought on the web).
  final String? switchNote;

  /// The package the account is on now, marked in the switch section.
  final ActivePlan? currentProductId;
  final bool loading;
  final bool busy;
  final ValueChanged<String> onSelect;
  final VoidCallback onPurchase;
  final VoidCallback onRestore;

  /// "Cancel subscription" on the active card: opens the store's management
  /// page, where cancelling only stops the renewal.
  final VoidCallback onManage;

  /// "I have a coupon code": the store's own redemption screen. Null hides
  /// the link.
  final VoidCallback? onRedeem;
  final VoidCallback onBack;

  /// The headline under test; null is the original.
  final String? headline;

  /// Free next to Premium; null draws the plain benefits list (Premium
  /// accounts, and the store screenshot).
  final List<PaywallCompareRow>? comparison;

  /// One line of social proof from the console; blank hides it.
  final String socialProof;

  /// Opened by the app rather than asked for: a close button instead of
  /// back.
  final bool offered;

  /// "Continue for free" under the button; null hides it.
  final VoidCallback? onContinueFree;

  const PaywallView({
    super.key,
    this.headline,
    this.comparison,
    this.socialProof = '',
    this.offered = false,
    this.onContinueFree,
    required this.offers,
    required this.selectedId,
    this.tiers = const [null],
    this.tier,
    this.onSelectTier,
    required this.aiPerDay,
    required this.isPremium,
    this.canSwitch = true,
    this.switchNote,
    this.currentProductId,
    required this.loading,
    required this.busy,
    required this.onSelect,
    required this.onPurchase,
    required this.onRestore,
    required this.onManage,
    this.onRedeem,
    required this.onBack,
  });

  PaywallOffer? get _selected {
    for (final offer in offers) {
      if (offer.id == selectedId) return offer;
    }
    return null;
  }

  String _tierLabel(HouseholdTier? tier) => switch (tier) {
    null => t.premium.tierPro,
    HouseholdTier.duo => t.premium.tierDuo,
    HouseholdTier.family => t.premium.tierFamily,
  };

  String _tierHint(HouseholdTier? tier) => switch (tier) {
    null => t.premium.tierProHint,
    HouseholdTier.duo => t.premium.tierDuoHint,
    HouseholdTier.family => t.premium.tierFamilyHint,
  };

  String _periodLabel(PaywallPeriod period) => switch (period) {
    PaywallPeriod.weekly => t.premium.periodWeekly,
    PaywallPeriod.monthly => t.premium.periodMonthly,
    PaywallPeriod.twoMonth => t.premium.periodTwoMonth,
    PaywallPeriod.threeMonth => t.premium.periodThreeMonth,
    PaywallPeriod.sixMonth => t.premium.periodSixMonth,
    PaywallPeriod.annual => t.premium.periodAnnual,
    PaywallPeriod.lifetime => t.premium.periodLifetime,
    PaywallPeriod.other => '',
  };

  /// "per month", for the sentence that says what the price becomes.
  String _perLabel(PaywallPeriod period) => switch (period) {
    PaywallPeriod.weekly => t.premium.perWeekly,
    PaywallPeriod.monthly => t.premium.perMonthly,
    PaywallPeriod.twoMonth => t.premium.perTwoMonth,
    PaywallPeriod.threeMonth => t.premium.perThreeMonth,
    PaywallPeriod.sixMonth => t.premium.perSixMonth,
    PaywallPeriod.annual => t.premium.perAnnual,
    PaywallPeriod.lifetime || PaywallPeriod.other => '',
  };

  /// The card's short line: the opening price and how long it holds. The
  /// full terms sit under the button.
  String _introShort(PaywallIntro intro) => intro.isFree
      ? '${t.premium.free} ${_introSpan(intro)}'
      : '${intro.priceString} ${_introSpan(intro)}';

  String _introSpan(PaywallIntro intro) => switch (intro.unit) {
    PaywallIntroUnit.day => t.premium.introDays(n: intro.count),
    PaywallIntroUnit.week => t.premium.introWeeks(n: intro.count),
    PaywallIntroUnit.month => t.premium.introMonths(n: intro.count),
    PaywallIntroUnit.year => t.premium.introYears(n: intro.count),
  };

  /// The whole deal in one sentence — what is paid now, for how long, and
  /// what the store charges after. Both stores require it next to the
  /// button (App Store 3.1.2, Play subscriptions policy).
  String _introTerms(PaywallOffer offer) {
    final intro = offer.intro!;
    final then = '${offer.priceString} ${_perLabel(offer.period)}'.trim();
    return intro.isFree
        ? t.premium.introFreeTerms(span: _introSpan(intro), then: then)
        : t.premium.introPaidTerms(
            price: intro.priceString,
            span: _introSpan(intro),
            then: then,
          );
  }

  @override
  Widget build(BuildContext context) {
    final selected = _selected;
    return ClayScaffold(
      appBar: ClayTopAppBar(
        title: t.premium.title,
        leadingIcon: offered ? Icons.close_rounded : Icons.arrow_back_rounded,
        onLeadingTap: onBack,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.marginMobile),
          children: [
            const SizedBox(height: AppSpacing.base),
            Center(
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: AppColors.primaryFixed,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.workspace_premium_rounded,
                  size: 48,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.gutter),
            Text(
              headline ?? t.premium.headline,
              textAlign: TextAlign.center,
              style: AppTextStyles.headlineMd,
            ),
            const SizedBox(height: AppSpacing.base),
            Text(
              t.premium.subtitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMd.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            if (comparison case final rows? when rows.isNotEmpty)
              _CompareTable(rows: rows)
            else
              ClayCard(
                radius: AppRadius.md,
                padding: const EdgeInsets.all(AppSpacing.gutter),
                child: Column(
                  children: [
                    _Benefit(
                      icon: Icons.block_rounded,
                      label: t.premium.benefitNoAds,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _Benefit(
                      icon: Icons.menu_book_rounded,
                      label: t.premium.benefitShared,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _Benefit(
                      icon: Icons.auto_awesome_rounded,
                      label: t.premium.benefitAi(count: aiPerDay),
                    ),
                    if (tier case final tier?) ...[
                      const SizedBox(height: AppSpacing.sm),
                      _Benefit(
                        icon: Icons.family_restroom_rounded,
                        label: t.premium.benefitHousehold(n: tier.seats),
                      ),
                    ],
                  ],
                ),
              ),
            const SizedBox(height: AppSpacing.md),
            if (isPremium) ...[
              _ActiveCard(onCancel: busy ? null : onManage),
              const SizedBox(height: AppSpacing.lg),
              Text(
                t.premium.switchTitle,
                style: AppTextStyles.headlineMd,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                canSwitch
                    ? t.premium.switchHint
                    : (switchNote ?? t.premium.switchInherited),
                textAlign: TextAlign.center,
                style: AppTextStyles.labelMd.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            if ((!isPremium || canSwitch) && !loading && tiers.length > 1) ...[
              ClaySegmentedControl(
                segments: [
                  for (final option in tiers)
                    ClaySegment(
                      label: _tierLabel(option),
                      icon: switch (option) {
                        null => Icons.person_rounded,
                        HouseholdTier.duo => Icons.people_rounded,
                        HouseholdTier.family => Icons.family_restroom_rounded,
                      },
                    ),
                ],
                selectedIndex: tiers.indexOf(tier).clamp(0, tiers.length - 1),
                onSelected: (index) => onSelectTier?.call(tiers[index]),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                _tierHint(tier),
                textAlign: TextAlign.center,
                style: AppTextStyles.labelSm.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            if (isPremium && !canSwitch)
              const SizedBox.shrink()
            else if (loading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (offers.isEmpty)
              Text(
                t.premium.unavailable,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMd.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              )
            else ...[
              if (!isPremium && socialProof.trim().isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.star_rounded,
                      size: 18,
                      color: AppColors.secondary,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Flexible(
                      child: Text(
                        socialProof.trim(),
                        textAlign: TextAlign.center,
                        style: AppTextStyles.labelMd.copyWith(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              for (final offer in offers) ...[
                _OfferCard(
                  offer: offer,
                  current:
                      isPremium &&
                      (currentProductId?.matches(offer.productId) ?? false),
                  periodLabel: _periodLabel(offer.period),
                  selected: offer.id == selectedId,
                  highlighted:
                      offer.id == PaywallOffer.defaultSelection(offers) &&
                      offers.length > 1,
                  introTerms: offer.intro == null
                      ? null
                      : _introShort(offer.intro!),
                  onTap: busy ? null : () => onSelect(offer.id),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.base),
              ClayButton(
                label: selected == null
                    ? ''
                    : isPremium && !selected.isLifetime
                    ? t.premium.switchTo(price: selected.priceString)
                    : selected.isLifetime
                    ? t.premium.buyFor(price: selected.priceString)
                    : selected.intro == null
                    ? t.premium.subscribeFor(price: selected.priceString)
                    : selected.intro!.isFree
                    ? t.premium.startFree
                    : t.premium.startFor(price: selected.intro!.priceString),
                icon: Icons.lock_open_rounded,
                expanded: true,
                onPressed:
                    busy ||
                        selected == null ||
                        (isPremium &&
                            (currentProductId?.matches(selected.productId) ??
                                false))
                    ? null
                    : onPurchase,
              ),
              if (selected?.intro != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _introTerms(selected!),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.labelMd.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
              ],
              if (!isPremium) ...[
                const SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.verified_user_rounded,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Flexible(
                      child: Text(
                        t.upsell.cancelAnytime,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.labelMd.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              if (onContinueFree != null) ...[
                const SizedBox(height: AppSpacing.xs),
                TextButton(
                  onPressed: busy ? null : onContinueFree,
                  child: Text(
                    t.upsell.continueFree,
                    style: AppTextStyles.labelMd.copyWith(
                      color: AppColors.onSurfaceVariant,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              Text(
                t.premium.legal,
                textAlign: TextAlign.center,
                style: AppTextStyles.labelSm.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.gutter),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.gutter,
              runSpacing: AppSpacing.xs,
              children: [
                if (!isPremium)
                  _LinkText(
                    label: t.premium.restore,
                    onTap: busy ? null : onRestore,
                  ),
                if (!isPremium && onRedeem != null)
                  _LinkText(
                    label: t.premium.redeem,
                    onTap: busy ? null : onRedeem,
                  ),
                _LinkText(
                  label: t.premium.terms,
                  onTap: () => _open(LegalLinks.terms),
                ),
                _LinkText(
                  label: t.premium.privacy,
                  onTap: () => _open(LegalLinks.privacy),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }

  Future<void> _open(Uri uri) async {
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      // A device without a browser: nothing to show, nothing to crash on.
      debugPrint('Legal link failed: $e');
    }
  }
}

/// One line of the free-vs-Premium table. A null [free] is a lock (not in
/// the free plan); a null [premium] is a tick.
class PaywallCompareRow {
  final String label;
  final String? free;
  final String? premium;

  const PaywallCompareRow({required this.label, this.free, this.premium});
}

class _CompareTable extends StatelessWidget {
  final List<PaywallCompareRow> rows;

  const _CompareTable({required this.rows});

  @override
  Widget build(BuildContext context) {
    final head = AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700);
    final cell = AppTextStyles.labelMd.copyWith(
      color: AppColors.onSurfaceVariant,
    );
    final premiumCell = AppTextStyles.labelMd.copyWith(
      color: AppColors.primary,
      fontWeight: FontWeight.w700,
    );
    Widget value(String? text, {required bool premium}) => text == null
        ? Icon(
            premium ? Icons.check_circle_rounded : Icons.lock_rounded,
            size: 20,
            color: premium ? AppColors.primary : AppColors.outline,
          )
        : Text(
            text,
            textAlign: TextAlign.center,
            style: premium ? premiumCell : cell,
          );
    return ClayCard(
      radius: AppRadius.md,
      padding: const EdgeInsets.all(AppSpacing.gutter),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(flex: 5, child: SizedBox.shrink()),
              Expanded(
                flex: 3,
                child: Text(
                  t.upsell.colFree,
                  textAlign: TextAlign.center,
                  style: head,
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  t.upsell.colPremium,
                  textAlign: TextAlign.center,
                  style: head.copyWith(color: AppColors.primary),
                ),
              ),
            ],
          ),
          for (final row in rows) ...[
            Divider(height: AppSpacing.md, color: AppColors.outlineVariant),
            Row(
              children: [
                Expanded(
                  flex: 5,
                  child: Text(row.label, style: AppTextStyles.bodyMd),
                ),
                Expanded(
                  flex: 3,
                  child: Center(child: value(row.free, premium: false)),
                ),
                Expanded(
                  flex: 3,
                  child: Center(child: value(row.premium, premium: true)),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Benefit({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.secondaryFixed,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 20, color: AppColors.onSecondaryFixedVariant),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(label, style: AppTextStyles.bodyMd)),
      ],
    );
  }
}

class _OfferCard extends StatelessWidget {
  final PaywallOffer offer;
  final String periodLabel;
  final bool selected;
  final bool highlighted;

  /// The opening deal spelled out, when the account can take one.
  final String? introTerms;
  final VoidCallback? onTap;

  /// The package the account is on now.
  final bool current;

  const _OfferCard({
    required this.offer,
    this.current = false,
    required this.periodLabel,
    required this.selected,
    required this.highlighted,
    required this.onTap,
    this.introTerms,
  });

  @override
  Widget build(BuildContext context) {
    return ClayCard(
      radius: AppRadius.md,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutter,
        vertical: AppSpacing.sm,
      ),
      onTap: onTap,
      isActive: selected,
      color: selected ? AppColors.primaryFixed : null,
      child: Row(
        children: [
          Icon(
            selected
                ? Icons.radio_button_checked_rounded
                : Icons.radio_button_off_rounded,
            color: selected ? AppColors.primary : AppColors.outline,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(periodLabel, style: AppTextStyles.bodyLg),
                if (current)
                  Text(
                    t.premium.currentPlan,
                    style: AppTextStyles.labelSm.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                else if (highlighted)
                  Text(
                    t.premium.bestValue,
                    style: AppTextStyles.labelSm.copyWith(
                      color: AppColors.secondary,
                    ),
                  ),
                if (introTerms case final terms?)
                  Text(
                    terms,
                    style: AppTextStyles.labelSm.copyWith(
                      color: AppColors.secondary,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          if (offer.intro case final intro?)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  intro.isFree ? t.premium.free : intro.priceString,
                  style: AppTextStyles.bodyLg.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  offer.priceString,
                  style: AppTextStyles.labelSm.copyWith(
                    color: AppColors.onSurfaceVariant,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ],
            )
          else
            Text(
              offer.priceString,
              style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w700),
            ),
        ],
      ),
    );
  }
}

class _ActiveCard extends StatelessWidget {
  final VoidCallback? onCancel;

  const _ActiveCard({required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return ClayCard(
      radius: AppRadius.md,
      padding: const EdgeInsets.all(AppSpacing.gutter),
      color: AppColors.secondaryFixed,
      child: Column(
        children: [
          Icon(
            Icons.verified_rounded,
            size: 40,
            color: AppColors.onSecondaryFixedVariant,
          ),
          const SizedBox(height: AppSpacing.base),
          // The card is a *fixed* mint in both themes, so its ink is the
          // fixed ink too — the default onSurface goes light in dark mode.
          Text(
            t.premium.activeTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.headlineMd.copyWith(
              color: AppColors.onSecondaryFixed,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            t.premium.activeBody,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMd.copyWith(
              color: AppColors.onSecondaryFixedVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ClayButton(
            label: t.premium.cancel,
            icon: Icons.cancel_outlined,
            expanded: true,
            onPressed: onCancel,
          ),
          const SizedBox(height: AppSpacing.base),
          // Says up front what cancelling does: renewal off, paid time kept,
          // nothing refunded — so nobody presses it expecting money back.
          Text(
            t.premium.cancelNote,
            textAlign: TextAlign.center,
            style: AppTextStyles.labelSm.copyWith(
              color: AppColors.onSecondaryFixedVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _LinkText extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const _LinkText({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.xs,
        ),
        child: Text(
          label,
          style: AppTextStyles.labelMd.copyWith(
            color: onTap == null ? AppColors.outline : AppColors.primary,
            decoration: TextDecoration.underline,
            decorationColor: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
