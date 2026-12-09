import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

part 'daily_usage_model.freezed.dart';
part 'daily_usage_model.g.dart';

/// What the account has spent of its daily allowances, and on which day.
///
/// Stored per account (the box is scoped by uid) and mirrored to
/// `users/{uid}/usage/current`, so a second device or a reinstall carries the
/// same count rather than a fresh one.
@freezed
@HiveType(typeId: 12)
sealed class DailyUsageModel with _$DailyUsageModel {
  static const hiveKey = 'dailyUsageBox';
  static const storageKey = 'current';

  const factory DailyUsageModel({
    /// `yyyy-MM-dd` in the device's timezone, from [TrustedClock].
    @HiveField(0) required String day,

    /// Shared recipes opened today, by feed id. A set rather than a count so
    /// re-opening a recipe already paid for costs nothing.
    @HiveField(1) @Default([]) List<String> viewedSharedIds,

    /// AI extractions from a link started today.
    @HiveField(2) @Default(0) int aiExtractions,

    /// The Sunday (`yyyy-MM-dd`) that starts the week [weekAiExtractions]
    /// counts; empty on a record written before the weekly cap existed.
    @HiveField(3) @Default('') String week,

    /// AI extractions from a link this week — a free account's second
    /// ceiling (Koby, 2026-12-10: one a day and three a week).
    @HiveField(4) @Default(0) int weekAiExtractions,
  }) = _DailyUsageModel;

  const DailyUsageModel._();

  factory DailyUsageModel.fromJson(Map<String, dynamic> json) =>
      _$DailyUsageModelFromJson(json);

  factory DailyUsageModel.empty(String day) =>
      DailyUsageModel(day: day, week: weekOf(day));

  /// The Sunday that starts the week of [day] (`yyyy-MM-dd`), the same
  /// form. Sunday because the week starts on it where the app began, and
  /// the reset day has to be one sentence in the copy.
  static String weekOf(String day) {
    final date = DateTime.tryParse(day);
    if (date == null) return '';
    final sunday = DateTime.utc(
      date.year,
      date.month,
      date.day,
    ).subtract(Duration(days: date.weekday % 7));
    String two(int n) => n.toString().padLeft(2, '0');
    return '${sunday.year}-${two(sunday.month)}-${two(sunday.day)}';
  }

  /// This week's extractions as of [today]'s week: the stored count while
  /// the week holds, nothing once a later week began.
  int weekCountFor(String today) {
    final current = weekOf(today);
    if (week.isEmpty) return current == weekOf(day) ? aiExtractions : 0;
    return current.compareTo(week) > 0 ? 0 : weekAiExtractions;
  }

  /// The record that applies on [today].
  ///
  /// Only a *later* day resets the day's counts, and only a later week the
  /// week's. An earlier one means the device clock was moved back (or a
  /// stale server read), and the safe answer is to keep what is stored
  /// rather than hand out a second allowance.
  DailyUsageModel forDay(String today) {
    if (today.compareTo(day) <= 0) return this;
    return DailyUsageModel(
      day: today,
      week: weekOf(today),
      weekAiExtractions: weekCountFor(today),
    );
  }

  /// The record that stands when two copies of the account's day meet: the
  /// one in memory and the one the cloud hydrate wrote to the box behind
  /// it. On the same day neither is trusted to be the smaller — the higher
  /// count and the union of the ids win, so a spend made on another device
  /// is never undone by a stale copy here. Across days the later day
  /// stands, as in [forDay].
  DailyUsageModel mergedWith(DailyUsageModel other) {
    final order = day.compareTo(other.day);
    if (order > 0) return this;
    if (order < 0) return other;
    return DailyUsageModel(
      day: day,
      viewedSharedIds: {...viewedSharedIds, ...other.viewedSharedIds}.toList(),
      aiExtractions: aiExtractions > other.aiExtractions
          ? aiExtractions
          : other.aiExtractions,
      week: weekOf(day),
      weekAiExtractions: weekCountFor(day) > other.weekCountFor(day)
          ? weekCountFor(day)
          : other.weekCountFor(day),
    );
  }
}
