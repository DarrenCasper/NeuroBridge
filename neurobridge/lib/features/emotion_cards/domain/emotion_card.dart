import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:neurobridge/core/theme/app_colors.dart';

part 'emotion_card.freezed.dart';

@freezed
abstract class EmotionCard with _$EmotionCard {
  const factory EmotionCard({
    required String id,
    required EmotionKind kind,
    required String emoji,
    required String label,
    @Default(false) bool isCustom,
  }) = _EmotionCard;
}
