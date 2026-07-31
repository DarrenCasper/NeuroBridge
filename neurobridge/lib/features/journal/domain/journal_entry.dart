import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/features/calm_mode/domain/effectiveness_rating.dart';
import 'package:neurobridge/features/child_profile/domain/caregiver_role.dart';

part 'journal_entry.freezed.dart';

@freezed
abstract class JournalEntry with _$JournalEntry {
  const factory JournalEntry({
    required String id,
    required String childId,
    required EmotionKind kind,
    required DateTime timestamp,
    required List<String> contextTags,
    required String description,
    required String trigger,
    required String whatTried,
    required String authorId,
    required String authorName,
    required CaregiverRole authorRole,
    EffectivenessRating? effectiveness,
    @Default(false) bool hasPhoto,
  }) = _JournalEntry;
}
