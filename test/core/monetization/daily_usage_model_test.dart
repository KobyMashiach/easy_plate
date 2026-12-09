import 'package:easy_plate/core/monetization/daily_usage_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const spent = DailyUsageModel(
    day: '2026-09-09',
    viewedSharedIds: ['a', 'b', 'c'],
    aiExtractions: 2,
  );

  test('the same day keeps its counts', () {
    expect(spent.forDay('2026-09-09'), same(spent));
  });

  test('a later day starts over', () {
    final next = spent.forDay('2026-09-10');
    expect(next.day, '2026-09-10');
    expect(next.viewedSharedIds, isEmpty);
    expect(next.aiExtractions, 0);
  });

  test(
    'an earlier day — the clock wound back — does not hand out a fresh allowance',
    () {
      expect(spent.forDay('2026-09-08'), same(spent));
      expect(spent.forDay('2025-12-31'), same(spent));
    },
  );

  test('round-trips through json for the cloud mirror', () {
    final json = spent.toJson();
    expect(DailyUsageModel.fromJson(json), spent);
  });

  group('two copies of the day meeting', () {
    test('the same day keeps the higher count and every id', () {
      const other = DailyUsageModel(
        day: '2026-09-09',
        viewedSharedIds: ['c', 'd'],
        aiExtractions: 5,
      );
      final merged = spent.mergedWith(other);
      expect(merged.aiExtractions, 5);
      expect(merged.viewedSharedIds, ['a', 'b', 'c', 'd']);
      // A copy that knows nothing new changes nothing.
      const full = DailyUsageModel(
        day: '2026-09-09',
        viewedSharedIds: ['a'],
        aiExtractions: 2,
        week: '2026-09-06',
        weekAiExtractions: 2,
      );
      expect(full.mergedWith(full), full);
    });

    test('across days the later day stands, whichever side holds it', () {
      const later = DailyUsageModel(day: '2026-09-10', aiExtractions: 1);
      expect(spent.mergedWith(later), later);
      expect(later.mergedWith(spent), later);
    });
  });

  group('the week', () {
    test('a week starts on Sunday', () {
      // 2026-12-10 is a Thursday; its week began on Sunday the 6th.
      expect(DailyUsageModel.weekOf('2026-12-10'), '2026-12-06');
      expect(DailyUsageModel.weekOf('2026-12-06'), '2026-12-06');
      expect(DailyUsageModel.weekOf('2026-12-05'), '2026-11-29');
    });

    test('a new day in the same week keeps the week\'s count', () {
      const thu = DailyUsageModel(
        day: '2026-12-10',
        aiExtractions: 1,
        week: '2026-12-06',
        weekAiExtractions: 3,
      );
      final fri = thu.forDay('2026-12-11');
      expect(fri.aiExtractions, 0);
      expect(fri.weekAiExtractions, 3);
      expect(fri.weekCountFor('2026-12-11'), 3);
      // Sunday: a new week.
      final sun = fri.forDay('2026-12-13');
      expect(sun.weekAiExtractions, 0);
    });

    test('a record from before the weekly count counts today into it', () {
      const legacy = DailyUsageModel(day: '2026-12-10', aiExtractions: 1);
      expect(legacy.weekCountFor('2026-12-10'), 1);
      expect(legacy.weekCountFor('2026-12-13'), 0);
    });

    test('two copies of one week keep the higher count', () {
      const a = DailyUsageModel(
        day: '2026-12-10',
        week: '2026-12-06',
        weekAiExtractions: 2,
      );
      const b = DailyUsageModel(
        day: '2026-12-10',
        week: '2026-12-06',
        weekAiExtractions: 3,
      );
      expect(a.mergedWith(b).weekAiExtractions, 3);
    });
  });
}
