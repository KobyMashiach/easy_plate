// The weekly half of the account's usage record (Dart DailyUsageModel
// `week` + `weekAiExtractions`, 2026-12-10): a free account extracts one
// recipe a day and at most `quota_ai_rewarded_weekly` a week, Sunday to
// Saturday. Both web writers of `usage/current` carry these two fields
// through, or a spend here would wipe the phone's weekly count.

export interface WeekFields {
  day: string;
  aiExtractions: number;
  week: string;
  weekAiExtractions: number;
}

/** DailyUsageModel.weekOf: the Sunday (yyyy-MM-dd) that starts the week of `day`. */
export function weekOf(day: string): string {
  const m = /^(\d{4})-(\d{2})-(\d{2})$/.exec(day);
  if (!m) return "";
  const d = new Date(Date.UTC(+m[1], +m[2] - 1, +m[3]));
  d.setUTCDate(d.getUTCDate() - d.getUTCDay());
  const two = (n: number) => String(n).padStart(2, "0");
  return `${d.getUTCFullYear()}-${two(d.getUTCMonth() + 1)}-${two(d.getUTCDate())}`;
}

/** DailyUsageModel.weekCountFor: this week's extractions as of `today`. */
export function weekCountFor(u: WeekFields, today: string): number {
  const current = weekOf(today);
  if (!u.week) return current === weekOf(u.day) ? u.aiExtractions : 0;
  return current > u.week ? 0 : u.weekAiExtractions;
}

export function readWeek(r: Record<string, unknown>): { week: string; weekAiExtractions: number } {
  return {
    week: typeof r.week === "string" ? r.week : "",
    weekAiExtractions:
      typeof r.weekAiExtractions === "number" && Number.isFinite(r.weekAiExtractions) ? Math.trunc(r.weekAiExtractions) : 0,
  };
}
