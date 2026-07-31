import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'calm_activity.freezed.dart';

@freezed
abstract class CalmActivity with _$CalmActivity {
  const factory CalmActivity({
    required String id,
    required String name,
    required int durationMinutes,
    required String description,
    required IconData icon,
  }) = _CalmActivity;
}
