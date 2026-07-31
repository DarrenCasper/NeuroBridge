import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/utils/haptics.dart';

/// Emotion grid tile: wash background, centered 48sp emoji, label below in
/// the accent color. Scales to 0.96 on press with a light haptic tick.
/// Color, emoji, and label are always shown together — never color alone.
class NbEmotionTile extends StatefulWidget {
  const NbEmotionTile({
    required this.emoji,
    required this.label,
    required this.accent,
    required this.wash,
    super.key,
    this.onTap,
    this.heroTag,
  });

  factory NbEmotionTile.fromKind(EmotionKind kind, {VoidCallback? onTap}) {
    return NbEmotionTile(
      emoji: kind.emoji,
      label: kind.label,
      accent: kind.accent,
      wash: kind.wash,
      onTap: onTap,
      heroTag: 'emotion-emoji-${kind.name}',
    );
  }

  final String emoji;
  final String label;
  final Color accent;
  final Color wash;
  final VoidCallback? onTap;
  final Object? heroTag;

  @override
  State<NbEmotionTile> createState() => _NbEmotionTileState();
}

class _NbEmotionTileState extends State<NbEmotionTile> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final scale = _pressed ? 0.96 : 1.0;
    final emoji = Text(widget.emoji, style: const TextStyle(fontSize: 48));

    return Semantics(
      button: true,
      label: widget.label,
      child: GestureDetector(
        onTapDown: widget.onTap == null
            ? null
            : (_) {
                _setPressed(true);
                Haptics.tilePress();
              },
        onTapUp: widget.onTap == null ? null : (_) => _setPressed(false),
        onTapCancel: widget.onTap == null ? null : () => _setPressed(false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: scale,
          duration: reduceMotion
              ? Duration.zero
              : const Duration(milliseconds: 100),
          child: ExcludeSemantics(
            child: Container(
              constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
              decoration: BoxDecoration(
                color: widget.wash,
                borderRadius: BorderRadius.circular(AppRadius.emotionTile),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.heroTag == null)
                    emoji
                  else
                    Hero(tag: widget.heroTag!, child: emoji),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    widget.label,
                    style: context.type.label.copyWith(
                      color: widget.accent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
