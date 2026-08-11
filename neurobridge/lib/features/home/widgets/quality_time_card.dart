import 'dart:async';

import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/utils/haptics.dart';
import 'package:neurobridge/core/widgets/nb_button.dart';
import 'package:neurobridge/core/widgets/nb_card.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

class _Suggestion {
  const _Suggestion({
    required this.emoji,
    required this.title,
    required this.description,
  });

  final String emoji;
  final String title;
  final String description;
}

const List<_Suggestion> _suggestions = [
  _Suggestion(
    emoji: '🎨',
    title: 'Menggambar bersama',
    description: '15 menit menggambar apa saja, tanpa aturan.',
  ),
  _Suggestion(
    emoji: '🧩',
    title: 'Menyusun puzzle',
    description: '15 menit menyusun puzzle favoritnya bersama.',
  ),
  _Suggestion(
    emoji: '📖',
    title: 'Membaca buku cerita',
    description: '15 menit membaca buku bergambar bersama.',
  ),
  _Suggestion(
    emoji: '🎶',
    title: 'Bernyanyi bersama',
    description: '15 menit bernyanyi lagu favoritnya.',
  ),
  _Suggestion(
    emoji: '🧸',
    title: 'Bermain peran',
    description: '15 menit bermain peran dengan mainan favorit.',
  ),
];

enum _CardState { suggested, done, dismissed }

/// A dismissible card suggesting a short quality-time activity. Purely
/// presentational — no fixture data backs this, it's a daily nudge, not a
/// record.
class QualityTimeCard extends StatefulWidget {
  const QualityTimeCard({super.key});

  @override
  State<QualityTimeCard> createState() => _QualityTimeCardState();
}

class _QualityTimeCardState extends State<QualityTimeCard> {
  _CardState _state = _CardState.suggested;

  late final _Suggestion _suggestion =
      _suggestions[DateTime.now().day % _suggestions.length];

  @override
  Widget build(BuildContext context) {
    if (_state == _CardState.dismissed) return const SizedBox.shrink();

    final colors = context.colors;
    final type = context.type;
    final isDone = _state == _CardState.done;

    return NbCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            label: _suggestion.title,
            excludeSemantics: true,
            child: Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.irisWash,
                shape: BoxShape.circle,
              ),
              child: Text(
                isDone ? '✅' : _suggestion.emoji,
                style: const TextStyle(fontSize: 20),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_suggestion.title, style: type.subtitle),
                const SizedBox(height: 2),
                Text(
                  isDone ? 'Selesai — kerja bagus!' : _suggestion.description,
                  style: type.body.copyWith(color: colors.slate),
                ),
                if (!isDone) ...[
                  const SizedBox(height: AppSpacing.md),
                  NbButton(
                    label: 'Tandai selesai',
                    variant: NbButtonVariant.secondary,
                    onPressed: () {
                      Haptics.confirm();
                      unawaited(
                        Posthog().capture(
                          eventName: 'quality_time_activity_completed',
                        ),
                      );
                      setState(() => _state = _CardState.done);
                    },
                  ),
                ],
              ],
            ),
          ),
          Semantics(
            button: true,
            label: 'Tutup pengingat',
            child: IconButton(
              onPressed: () {
                unawaited(
                  Posthog().capture(
                    eventName: 'quality_time_suggestion_dismissed',
                  ),
                );
                setState(() => _state = _CardState.dismissed);
              },
              icon: const Icon(Icons.close_rounded),
              color: colors.slate,
              iconSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}
