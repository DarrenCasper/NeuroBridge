import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:neurobridge/features/child_profile/domain/caregiver_role.dart';

part 'caregiver.freezed.dart';

@freezed
abstract class Caregiver with _$Caregiver {
  const factory Caregiver({
    required String id,
    required String childId,
    required String name,
    required CaregiverRole role,
    required String avatarEmoji,
  }) = _Caregiver;
}
