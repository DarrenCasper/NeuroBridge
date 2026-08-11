import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/utils/date_format.dart';
import 'package:neurobridge/features/child_profile/domain/caregiver_role.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';

/// A single row in the Jurnal list: day rail, emotion pill, timestamp,
/// description, and — deliberately not an afterthought — who logged it.
/// The author chip is the whole collaborative point of the product, so it
/// gets its own full-width line with a role emoji, name, and role label,
/// not a tiny corner icon.
class JournalEntryRow extends StatelessWidget {
  const JournalEntryRow({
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
      color: colors.paper,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenEdge,
            vertical: AppSpacing.md,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 36,
                child: Column(
                  children: [
                    Text(
                      AppDateFormat.dayNumber.format(entry.timestamp),
                      style: type.subtitle,
                    ),
                    Text(
                      AppDateFormat.dayAbbrev.format(entry.timestamp),
                      style: type.caption.copyWith(color: colors.slate),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _EmotionPill(kind: kind),
                        const Spacer(),
                        Text(
                          AppDateFormat.time.format(entry.timestamp),
                          style: type.caption.tabular,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      entry.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: type.body.copyWith(color: colors.ink),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _AuthorChip(
                      name: entry.authorName,
                      role: entry.authorRole,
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

    final staggerIndex = index.clamp(0, 7);
    return row
        .animate(delay: (staggerIndex * 40).ms)
        .fadeIn(duration: 250.ms)
        .slideY(begin: 0.08, curve: Curves.easeOutCubic, duration: 250.ms);
  }
}

class _EmotionPill extends StatelessWidget {
  const _EmotionPill({required this.kind});

  final EmotionKind kind;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: kind.label,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: 2,
        ),
        decoration: BoxDecoration(
          color: kind.wash,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(kind.emoji, style: const TextStyle(fontSize: 14)),
            const SizedBox(width: 4),
            Text(
              kind.label,
              style: context.type.label.copyWith(
                color: kind.accent,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthorChip extends StatelessWidget {
  const _AuthorChip({required this.name, required this.role});

  final String name;
  final CaregiverRole role;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Semantics(
      label: 'Dicatat oleh $name, ${role.label}',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: 3,
        ),
        decoration: BoxDecoration(
          color: colors.irisWash,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(role.emoji, style: const TextStyle(fontSize: 13)),
            const SizedBox(width: 6),
            Flexible(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: name,
                      style: context.type.caption.copyWith(
                        color: colors.irisDeep,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: ' · ${role.label}',
                      style: context.type.caption.copyWith(
                        color: colors.slate,
                      ),
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
