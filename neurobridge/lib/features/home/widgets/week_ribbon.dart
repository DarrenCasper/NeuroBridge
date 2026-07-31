import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/utils/date_format.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';

/// The signature Beranda component: a 7-column Sen–Min grid where each
/// logged emotion that day is a small capsule, stacked chronologically.
/// A parent should be able to read the shape of the week without reading
/// a word — column height alone tells the story.
///
/// Capsules stay visually compact by design, so on dense days their
/// individual tap target falls under the usual 48×48 minimum. Every
/// capsule still carries a full `Semantics` label so screen reader and
/// switch-control users can reach it without depending on pixel size;
/// sighted touch users get the best target the column height allows.
class WeekRibbon extends StatelessWidget {
  const WeekRibbon({
    required this.entries,
    required this.onEntryTap,
    super.key,
  });

  final List<JournalEntry> entries;
  final ValueChanged<JournalEntry> onEntryTap;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final monday = today.subtract(Duration(days: today.weekday - 1));
    final days = List.generate(7, (i) => monday.add(Duration(days: i)));

    final byDay = <DateTime, List<JournalEntry>>{
      for (final day in days) day: <JournalEntry>[],
    };
    for (final entry in entries) {
      final ts = entry.timestamp;
      final day = DateTime(ts.year, ts.month, ts.day);
      byDay[day]?.add(entry);
    }
    for (final list in byDay.values) {
      list.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    }

    final reduceMotion = MediaQuery.of(context).disableAnimations;
    var capsuleIndex = 0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final day in days) ...[
          Expanded(
            child: _DayColumn(
              day: day,
              isToday: day == today,
              entries: byDay[day]!,
              reduceMotion: reduceMotion,
              nextIndex: () => capsuleIndex++,
              onEntryTap: onEntryTap,
            ),
          ),
          if (day != days.last) const SizedBox(width: AppSpacing.xs),
        ],
      ],
    );
  }
}

class _DayColumn extends StatelessWidget {
  const _DayColumn({
    required this.day,
    required this.isToday,
    required this.entries,
    required this.reduceMotion,
    required this.nextIndex,
    required this.onEntryTap,
  });

  final DateTime day;
  final bool isToday;
  final List<JournalEntry> entries;
  final bool reduceMotion;
  final int Function() nextIndex;
  final ValueChanged<JournalEntry> onEntryTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final type = context.type;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: isToday ? colors.irisWash : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        children: [
          Text(
            AppDateFormat.dayAbbrev.format(day),
            style: type.caption.copyWith(
              color: isToday ? colors.iris : colors.slate,
              fontWeight: isToday ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          Text(
            AppDateFormat.dayNumber.format(day),
            style: type.label.copyWith(
              color: isToday ? colors.iris : colors.ink,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final entry in entries)
            Padding(
              key: ValueKey(entry.id),
              padding: const EdgeInsets.only(bottom: 3),
              child: _EmotionCapsule(
                entry: entry,
                reduceMotion: reduceMotion,
                index: nextIndex(),
                onTap: () => onEntryTap(entry),
              ),
            ),
        ],
      ),
    );
  }
}

class _EmotionCapsule extends StatelessWidget {
  const _EmotionCapsule({
    required this.entry,
    required this.reduceMotion,
    required this.index,
    required this.onTap,
  });

  final JournalEntry entry;
  final bool reduceMotion;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final kind = entry.kind;

    final capsule = Semantics(
      button: true,
      label:
          '${kind.label} pukul ${AppDateFormat.time.format(entry.timestamp)}',
      child: GestureDetector(
        onTap: onTap,
        child: ExcludeSemantics(
          child: Container(
            height: 20,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: kind.accent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(kind.emoji, style: const TextStyle(fontSize: 11)),
          ),
        ),
      ),
    );

    if (reduceMotion) return capsule;

    return capsule
        .animate(delay: (index * 30).ms)
        .scaleXY(begin: 0.8, curve: Curves.easeOutCubic, duration: 220.ms)
        .fadeIn(duration: 220.ms);
  }
}
