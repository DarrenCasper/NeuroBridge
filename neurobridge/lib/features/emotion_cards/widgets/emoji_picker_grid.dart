import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';

/// A curated set of emoji for the custom emotion card picker — Flutter has
/// no built-in system emoji keyboard, so this stands in for one.
const List<String> curatedEmoji = [
  '😀',
  '😄',
  '😆',
  '🥹',
  '🥰',
  '😍',
  '🤩',
  '🥳',
  '😋',
  '🤗',
  '😴',
  '🥱',
  '😢',
  '😭',
  '😡',
  '😠',
  '😱',
  '😨',
  '😰',
  '🤔',
  '😐',
  '🙁',
  '😔',
  '🤤',
];

class EmojiPickerGrid extends StatelessWidget {
  const EmojiPickerGrid({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GridView.count(
      crossAxisCount: 6,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: AppSpacing.sm,
      crossAxisSpacing: AppSpacing.sm,
      children: [
        for (final emoji in curatedEmoji)
          _EmojiOption(
            emoji: emoji,
            selected: emoji == selected,
            onTap: () => onSelected(emoji),
            colors: colors,
          ),
      ],
    );
  }
}

class _EmojiOption extends StatelessWidget {
  const _EmojiOption({
    required this.emoji,
    required this.selected,
    required this.onTap,
    required this.colors,
  });

  final String emoji;
  final bool selected;
  final VoidCallback onTap;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: 'Emoji $emoji',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: ExcludeSemantics(
          child: Container(
            constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? colors.irisWash : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(
                color: selected ? colors.iris : Colors.transparent,
              ),
            ),
            child: Text(emoji, style: const TextStyle(fontSize: 24)),
          ),
        ),
      ),
    );
  }
}
