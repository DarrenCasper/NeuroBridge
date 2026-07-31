import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:neurobridge/features/calm_mode/domain/effectiveness_rating.dart';

part 'calm_session_record.freezed.dart';

@freezed
abstract class CalmSessionRecord with _$CalmSessionRecord {
  const factory CalmSessionRecord({
    required String id,
    required String childId,
    required String activityId,
    required EffectivenessRating rating,
    required DateTime timestamp,
  }) = _CalmSessionRecord;
}
