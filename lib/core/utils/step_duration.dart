/// "mm:ss", or "h:mm:ss" past the hour.
String formatClock(int seconds) {
  final h = seconds ~/ 3600;
  final m = (seconds % 3600) ~/ 60;
  final s = seconds % 60;
  String two(int n) => n.toString().padLeft(2, '0');
  return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
}

final _number = RegExp(r'(\d+(?:[.,]\d+)?)');
final _minuteWord = RegExp(
  r'^(minutes?|mins?|min\.?|דקות|דקה|דק[׳\x27]?|دقائق|دقيقة|minutes?|мин(?:ут[аыу]?)?\.?)$',
  caseSensitive: false,
);
final _hourWord = RegExp(
  r'^(hours?|hrs?|hr\.?|h|שעות|שעה|ساعات|ساعة|heures?|час(?:а|ов)?)$',
  caseSensitive: false,
);

/// The first duration a step names, in seconds, across the app's languages:
/// "4 minutes", "4 דקות", "4 دقائق", "4 min", "4 мин", and hours likewise.
/// A range such as "4-5 minutes" takes its first number. Returns null when
/// the step names no duration.
int? parseStepDuration(String step) => parseStepDurationRange(step)?.min;

/// The first duration a step names, as the range it was written with:
/// "10-13 דקות" is 600–780 s, "4 to 5 minutes" 240–300 s. A single value
/// gives min == max. Returns null when the step names no duration.
({int min, int max})? parseStepDurationRange(String step) {
  // Durations written without a digit.
  const words = <String, int>{
    'חצי שעה': 30 * 60,
    'רבע שעה': 15 * 60,
    'half an hour': 30 * 60,
    'quarter of an hour': 15 * 60,
    'نصف ساعة': 30 * 60,
    'ربع ساعة': 15 * 60,
    'دقيقتين': 2 * 60,
    'ساعتين': 2 * 3600,
    'une demi-heure': 30 * 60,
    'полчаса': 30 * 60,
  };
  final lower = step.toLowerCase();
  ({int min, int max})? best;
  int bestAt = lower.length;
  for (final entry in words.entries) {
    final at = lower.indexOf(entry.key);
    if (at >= 0 && at < bestAt) {
      best = (min: entry.value, max: entry.value);
      bestAt = at;
    }
  }

  // "4 minutes", "4-5 minutes", "4 to 5 minutes", "כ-10–13 דקות": the unit
  // word follows the number, possibly after a second number and a
  // separator, in the same token or the next ones.
  final tokens = step.split(RegExp(r'\s+'));
  for (var i = 0; i < tokens.length; i++) {
    if (!_number.hasMatch(tokens[i])) continue;
    var j = i + 1;
    while (j < tokens.length &&
        j <= i + 3 &&
        (_number.hasMatch(tokens[j]) ||
            RegExp(r'^(-|–|to|עד|إلى|à|до)$').hasMatch(tokens[j]))) {
      j++;
    }
    if (j >= tokens.length) continue;
    final unit = tokens[j].replaceAll(RegExp(r'[,.;:!?)]+$'), '');
    final int scale;
    if (_minuteWord.hasMatch(unit)) {
      scale = 60;
    } else if (_hourWord.hasMatch(unit)) {
      scale = 3600;
    } else {
      continue;
    }
    final values = [
      for (final token in tokens.sublist(i, j))
        for (final m in _number.allMatches(token))
          double.parse(m.group(1)!.replaceAll(',', '.')),
    ];
    final low = (values.first * scale).round();
    // The last number is the top of a range; anything not above the
    // first is not a range ("10 or 5 minutes" reads as 10).
    final high = (values.last * scale).round();
    final at = step.indexOf(tokens[i]);
    if (at < bestAt && low > 0) {
      best = (min: low, max: high > low ? high : low);
      bestAt = at;
    }
    break;
  }
  return best == null || best.min <= 0 ? null : best;
}

/// The lengths offered for a range, in seconds, lowest first and both ends
/// included: exactly what the step wrote, nothing outside it. A single
/// value ("10 minutes") offers only itself; "10–13 minutes" every minute,
/// 10, 11, 12, 13. Past 16 picks ("1–2 hours") the row would be a wall of
/// buttons, so it steps by 5 minutes, still ending on the written top.
List<int> timerLengthOptions(int min, int max) {
  if (max <= min) return [min];
  const maxPicks = 16;
  final span = max - min;
  final step = span ~/ 60 < maxPicks ? 60 : 300;
  if (span < step) return [min, max];
  final picks = <int>[for (var s = min; s < max; s += step) s];
  return [...picks, max];
}
