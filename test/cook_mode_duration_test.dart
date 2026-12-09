import 'package:easy_plate/core/utils/step_duration.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Each step names a duration the way recipes in that language do.
  const cases = <String, int?>{
    'Sear the salmon skin-side down for 4 minutes until golden.': 240,
    'Simmer 4-5 minutes, then stir.': 240,
    'Bake for 1.5 hours at 180°C.': 5400,
    'צורבים את הסלמון עם העור כלפי מטה 4 דקות עד להזהבה.': 240,
    'מבשלים חצי שעה על אש נמוכה': 1800,
    'מכניסים לתנור ל-25 דק׳.': 1500,
    'اتركه على النار 10 دقائق.': 600,
    'اتركه يغلي دقيقتين.': 120,
    'Laisser mijoter 20 minutes.': 1200,
    'Варить 15 мин.': 900,
    'Варить полчаса.': 1800,
    'Add 2 cups of flour and 3 eggs.': null,
    'Serve at 180 degrees.': null,
  };

  cases.forEach((text, expected) {
    test('duration of "$text"', () {
      expect(parseStepDuration(text), expected);
    });
  });

  // The range a step was written with: what the timer lets the cook pick.
  const ranges = <String, (int, int)?>{
    'יוצקים לשקעים ואופים כ-10–13 דקות, עד להזהבה קלה.': (600, 780),
    'Simmer 4-5 minutes, then stir.': (240, 300),
    'Bake 20 to 25 minutes.': (1200, 1500),
    'אופים 1-2 שעות': (3600, 7200),
    'Laisser mijoter 20 minutes.': (1200, 1200),
    'מבשלים חצי שעה על אש נמוכה': (1800, 1800),
    'Yotzkim ad 2/3 govah.': null,
  };
  ranges.forEach((text, expected) {
    test('range of "$text"', () {
      final range = parseStepDurationRange(text);
      expect(range == null ? null : (range.min, range.max), expected);
    });
  });

  test('length options', () {
    expect(timerLengthOptions(600, 780), [600, 660, 720, 780]);
    expect(timerLengthOptions(600, 600), [600]);
    expect(timerLengthOptions(600, 630), [600, 630]);
    // Every minute the step wrote, up to a quarter of an hour apart.
    expect(timerLengthOptions(600, 1200), [
      for (var m = 10; m <= 20; m++) m * 60,
    ]);
    // An hour to two: 5-minute steps, both ends.
    final wide = timerLengthOptions(3600, 7200);
    expect(wide.first, 3600);
    expect(wide.last, 7200);
    expect(wide[1] - wide[0], 300);
  });

  test('clock format', () {
    expect(formatClock(240), '04:00');
    expect(formatClock(5400), '1:30:00');
    expect(formatClock(7), '00:07');
  });
}
