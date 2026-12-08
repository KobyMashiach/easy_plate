import 'package:easy_plate/core/monetization/upsell_reminders.dart';
import 'package:easy_plate/core/utils/i18n/strings.g.dart';
import 'package:easy_plate/features/premium/domain/paywall_offer.dart';
import 'package:easy_plate/features/premium/domain/paywall_source.dart';
import 'package:easy_plate/features/premium/presentation/pages/paywall_page.dart';
import 'package:easy_plate/features/premium/presentation/upsell_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(Widget child) => TranslationProvider(
  child: MaterialApp(
    locale: const Locale('he'),
    supportedLocales: AppLocaleUtils.supportedLocales,
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    home: child,
  ),
);

const _trialOffer = PaywallOffer(
  id: 'monthly',
  priceString: '₪20.00',
  period: PaywallPeriod.monthly,
  intro: PaywallIntro(
    priceString: '₪0.00',
    isFree: true,
    count: 3,
    unit: PaywallIntroUnit.day,
  ),
);

void main() {
  setUp(() => LocaleSettings.setLocaleSync(AppLocale.he));

  group('moment pacing', () {
    final now = DateTime(2026, 12, 8, 12);
    bool due({
      int saves = 3,
      int momentAt = 3,
      int moments = 0,
      int? lastOfferMillis,
      Duration cooldown = const Duration(days: 3),
    }) => UpsellService.momentDue(
      saves: saves,
      momentAt: momentAt,
      moments: moments,
      lastOfferMillis: lastOfferMillis,
      cooldown: cooldown,
      now: now,
    );

    test('the Nth save and three times N are the moments', () {
      expect(due(saves: 2), isFalse);
      expect(due(saves: 3), isTrue);
      expect(due(saves: 4), isFalse);
      expect(due(saves: 9), isTrue);
    });

    test('0 in the console means never', () {
      expect(due(momentAt: 0, saves: 0), isFalse);
    });

    test('no more than the lifetime cap', () {
      expect(due(moments: UpsellService.maxMoments), isFalse);
    });

    test('an offer inside the cooldown holds the next one back', () {
      final yesterday = now.subtract(const Duration(days: 1));
      final lastWeek = now.subtract(const Duration(days: 7));
      expect(due(lastOfferMillis: yesterday.millisecondsSinceEpoch), isFalse);
      expect(due(lastOfferMillis: lastWeek.millisecondsSinceEpoch), isTrue);
    });
  });

  group('reminder times', () {
    test('the sequence rings in the evening, N days on', () {
      final at = UpsellReminders.daysFromNow(
        3,
        hour: 19,
        now: DateTime(2026, 12, 30, 23, 40),
      );
      expect(at, DateTime(2027, 1, 2, 19));
    });

    test('the unfinished-purchase reminder never rings at night', () {
      expect(
        UpsellReminders.abandonedAt(DateTime(2026, 12, 8, 23, 30)),
        DateTime(2026, 12, 9, 20),
      );
      expect(
        UpsellReminders.abandonedAt(DateTime(2026, 12, 8, 6, 15)),
        DateTime(2026, 12, 9, 10),
      );
      expect(
        UpsellReminders.abandonedAt(DateTime(2026, 12, 8, 14, 25)),
        DateTime(2026, 12, 9, 14, 25),
      );
    });
  });

  test('a source survives the route and only offered ones get a way out', () {
    for (final source in PaywallSource.values) {
      expect(PaywallSource.parse(source.name), source);
    }
    expect(PaywallSource.parse(null), PaywallSource.menu);
    expect(PaywallSource.parse('junk'), PaywallSource.menu);
    expect(PaywallSource.menu.offered, isFalse);
    expect(PaywallSource.locked.offered, isFalse);
    expect(PaywallSource.firstRun.offered, isTrue);
    expect(PaywallSource.quota.offered, isTrue);
  });

  testWidgets(
    'an offered paywall: comparison, trial, cancel-anytime and continue free',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 5000);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      var continued = 0;
      await tester.pumpWidget(
        _app(
          PaywallView(
            offers: const [_trialOffer],
            selectedId: 'monthly',
            aiPerDay: 10,
            isPremium: false,
            loading: false,
            busy: false,
            offered: true,
            headline: t.upsell.headlineB,
            socialProof: '4.8 ★',
            comparison: [
              PaywallCompareRow(
                label: t.upsell.rowAi,
                free: t.upsell.perDayWithVideo(n: 1),
                premium: t.upsell.perDay(n: 10),
              ),
              const PaywallCompareRow(label: 'מצב בישול'),
            ],
            onContinueFree: () => continued++,
            onSelect: (_) {},
            onPurchase: () {},
            onRestore: () {},
            onManage: () {},
            onBack: () {},
          ),
        ),
      );

      expect(find.text(t.upsell.headlineB), findsOneWidget);
      expect(find.text(t.premium.headline), findsNothing);
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      expect(find.text(t.upsell.colPremium), findsOneWidget);
      expect(find.text(t.upsell.perDay(n: 10)), findsOneWidget);
      // A Premium-only feature: locked for free, ticked for Premium.
      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
      expect(find.text('4.8 ★'), findsOneWidget);
      // The trial sells: free now, the price after, cancel at any time.
      expect(find.text(t.premium.startFree), findsOneWidget);
      expect(find.text(t.upsell.cancelAnytime), findsOneWidget);

      await tester.tap(find.text(t.upsell.continueFree));
      expect(continued, 1);
    },
  );

  testWidgets('asked for from the menu: back, and no continue-free', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        PaywallView(
          offers: const [_trialOffer],
          selectedId: 'monthly',
          aiPerDay: 10,
          isPremium: false,
          loading: false,
          busy: false,
          onSelect: (_) {},
          onPurchase: () {},
          onRestore: () {},
          onManage: () {},
          onBack: () {},
        ),
      ),
    );
    expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
    expect(find.text(t.upsell.continueFree), findsNothing);
    // No comparison given: the original benefits list.
    expect(find.text(t.premium.benefitNoAds), findsOneWidget);
  });
}
