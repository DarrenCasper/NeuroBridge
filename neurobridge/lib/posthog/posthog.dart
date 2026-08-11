import 'package:flutter/foundation.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

/// Build-time PostHog configuration supplied with `--dart-define`.
abstract final class PosthogEnv {
  static const projectToken = String.fromEnvironment('POSTHOG_PROJECT_TOKEN');
  static const host = String.fromEnvironment('POSTHOG_HOST');
}

/// Configures the shared PostHog client before the application starts.
///
/// Provide `POSTHOG_PROJECT_TOKEN` and `POSTHOG_HOST` through `--dart-define`
/// for Flutter builds. In production, missing configuration leaves analytics
/// disabled; debug builds throw so missed events are visible during
/// development.
Future<void> setupPostHog() async {
  if (PosthogEnv.projectToken.isEmpty) {
    if (kDebugMode) {
      throw StateError(
        'POSTHOG_PROJECT_TOKEN variable required by PostHog is missing or '
        'un-configured, this causes events to be silently missed. This error '
        'stops appearing once POSTHOG_PROJECT_TOKEN is configured',
      );
    }
    return;
  }

  if (PosthogEnv.host.isEmpty) {
    if (kDebugMode) {
      throw StateError(
        'POSTHOG_HOST variable required by PostHog is missing or '
        'un-configured, '
        'this causes events to be silently missed. This error stops appearing '
        'once POSTHOG_HOST is configured',
      );
    }
    return;
  }

  final config = PostHogConfig(PosthogEnv.projectToken)
    ..host = PosthogEnv.host
    ..debug = kDebugMode;

  config.errorTrackingConfig.captureFlutterErrors = true;
  config.errorTrackingConfig.capturePlatformDispatcherErrors = true;
  config.errorTrackingConfig.inAppIncludes.add('package:neurobridge');

  // Default masking (maskAllTexts / maskAllImages / maskAllPlatformViews)
  // stays on — entries here can include a child's name, diagnosis notes,
  // and behavioral detail, so replay must never show raw text or images.
  config.sessionReplay = true;

  await Posthog().setup(config);
}
