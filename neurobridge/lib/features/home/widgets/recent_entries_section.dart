import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/utils/date_format.dart';
import 'package:neurobridge/core/widgets/nb_card.dart';
import 'package:neurobridge/core/widgets/nb_empty_state.dart';
import 'package:neurobridge/core/widgets/nb_section_header.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';

class RecentEntriesSection extends StatelessWidget {
  const RecentEntriesSection({
    required this.entries,
    required this.onEntryTap,
    required this.onSeeAll,
    super.key,
  });

  final List<JournalEntry> entries;
  final ValueChanged<JournalEntry> onEntryTap;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NbSectionHeader(
          title: 'Riwayat terkini',
          actionLabel: entries.isEmpty ? null : 'Lihat semua',
          onAction: entries.isEmpty ? null : onSeeAll,
        ),
        const SizedBox(height: AppSpacing.md),
        if (entries.isEmpty)
          NbCard(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl),
            child: NbEmptyState(
              emoji: '📔',
              message: 'Belum ada catatan hari ini.',
              actionLabel: 'Tulis entri pertama',
              onAction: onSeeAll,
            ),
          )
        else
          NbCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < entries.length; i++) ...[
                  if (i > 0)
                    Divider(height: 1, color: colors.hairline, indent: 16),
                  _RecentEntryRow(
                    key: ValueKey(entries[i].id),
                    entry: entries[i],
                    index: i,
                    onTap: () => onEntryTap(entries[i]),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _RecentEntryRow extends StatelessWidget {
  const _RecentEntryRow({
    required this.entry,
    required this.index,
    required this.onTap,
    super.key,
  });

  final JournalEntry entry;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final type = context.type;
    final kind = entry.kind;
    final reduceMotion = MediaQuery.of(context).disableAnimations;

    final row = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Semantics(
                label: kind.label,
                excludeSemantics: true,
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: kind.wash,
                  child: Text(
                    kind.emoji,
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          kind.label,
                          style: type.label.copyWith(color: kind.accent),
                        ),
                        const Spacer(),
                        Text(
                          AppDateFormat.time.format(entry.timestamp),
                          style: type.caption.tabular,
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      entry.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: type.body.copyWith(color: colors.slate),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (reduceMotion) return row;

    return row
        .animate(delay: (index * 40).ms)
        .fadeIn(duration: 250.ms)
        .slideY(begin: 0.08, curve: Curves.easeOutCubic, duration: 250.ms);
  }
}
