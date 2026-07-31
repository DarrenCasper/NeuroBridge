import 'package:flutter/services.dart';

/// Thin wrapper around [HapticFeedback] so call sites read as intent
/// ("tile press", "entry saved") rather than raw platform calls.
abstract final class Haptics {
  static void tilePress() => HapticFeedback.lightImpact();

  static void confirm() => HapticFeedback.lightImpact();
}
