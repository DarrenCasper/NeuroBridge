import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/features/home/domain/neuro_insight.dart';

/// Insight card on `irisWash` with a rounded left accent bar in `iris`.
/// Always phrased as an observation, never a diagnosis.
class NeuroInsightCard extends StatelessWidget {
  const NeuroInsightCard({required this.insight, super.key});

  final NeuroInsight? insight;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final type = context.type;

    return Container(
      decoration: BoxDecoration(
        color: colors.irisWash,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: colors.iris,
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(AppRadius.card),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Neuro berkata…',
                      style: type.subtitle.copyWith(color: colors.irisDeep),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      insight?.text ??
                          'Neuro belum menemukan pola. Catat beberapa hari '
                              'lagi untuk melihat wawasan pertama.',
                      style: type.body.copyWith(color: colors.ink),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
