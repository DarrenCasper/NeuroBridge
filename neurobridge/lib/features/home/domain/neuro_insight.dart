import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';

/// A single observation surfaced on the "Neuro berkata…" card. Always
/// phrased as an observation, never a diagnosis — and always computed from
/// the actual journal history, never hand-authored, so it can't drift out
/// of sync with the data it's describing.
class NeuroInsight {
  const NeuroInsight({required this.emotion, required this.text});

  final EmotionKind emotion;
  final String text;
}

/// Looks at the last 7 days of [entries] for one child and surfaces the
/// most frequent emotion, the hour it tends to happen, and — if one trigger
/// dominates those entries — a tentative "mungkin terkait" hint. Returns
/// null when there isn't enough recent history to say anything meaningful.
NeuroInsight? computeNeuroInsight(
  List<JournalEntry> entries, {
  DateTime? now,
}) {
  final reference = now ?? DateTime.now();
  final sevenDaysAgo = reference.subtract(const Duration(days: 7));
  final recent = entries
      .where((e) => e.timestamp.isAfter(sevenDaysAgo))
      .toList();
  if (recent.length < 3) return null;

  final countByEmotion = <EmotionKind, int>{};
  for (final entry in recent) {
    countByEmotion[entry.kind] = (countByEmotion[entry.kind] ?? 0) + 1;
  }
  final topEmotionEntry = countByEmotion.entries.reduce(
    (a, b) => a.value >= b.value ? a : b,
  );
  if (topEmotionEntry.value < 2) return null;
  final topEmotion = topEmotionEntry.key;

  final matching = recent.where((e) => e.kind == topEmotion).toList();

  final countByHour = <int, int>{};
  for (final entry in matching) {
    final hour = entry.timestamp.hour;
    countByHour[hour] = (countByHour[hour] ?? 0) + 1;
  }
  final topHourEntry = countByHour.entries.reduce(
    (a, b) => a.value >= b.value ? a : b,
  );
  final hour = topHourEntry.key.toString().padLeft(2, '0');

  final countByTrigger = <String, int>{};
  for (final entry in matching) {
    if (entry.trigger.isEmpty) continue;
    countByTrigger[entry.trigger] = (countByTrigger[entry.trigger] ?? 0) + 1;
  }
  String? dominantTrigger;
  if (countByTrigger.isNotEmpty) {
    final topTriggerEntry = countByTrigger.entries.reduce(
      (a, b) => a.value >= b.value ? a : b,
    );
    if (topTriggerEntry.value / matching.length >= 0.5) {
      dominantTrigger = topTriggerEntry.key;
    }
  }

  final buffer = StringBuffer(
    '${topEmotion.label} paling sering muncul sekitar pukul '
    '$hour.00 dalam 7 hari terakhir.',
  );
  if (dominantTrigger != null) {
    buffer.write(' Mungkin terkait ${dominantTrigger.toLowerCase()}.');
  }

  return NeuroInsight(emotion: topEmotion, text: buffer.toString());
}
