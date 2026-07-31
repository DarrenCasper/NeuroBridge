import 'package:freezed_annotation/freezed_annotation.dart';

part 'child_profile.freezed.dart';

@freezed
abstract class ChildProfile with _$ChildProfile {
  const factory ChildProfile({
    required String id,
    required String name,
    required int age,
    required String avatarEmoji,
    required String diagnosisNote,
    required String therapySchedule,
  }) = _ChildProfile;
}
