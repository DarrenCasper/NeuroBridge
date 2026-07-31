/// Path constants for every route in the app. Declared up front per the
/// spec's route table even though later phases wire most of them in.
abstract final class Routes {
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String setupChild = '/setup-child';

  static const String home = '/home';
  static const String cards = '/cards';
  static const String cardDetail = '/cards/:id';
  static const String journal = '/journal';
  static const String journalNew = '/journal/new';
  static const String journalDetail = '/journal/:id';
  static const String calm = '/calm';
  static const String calmActivity = '/calm/:activityId';
  static const String progress = '/progress';

  static const String profile = '/profile';
  static const String profileSwitch = '/profile/switch';
  static const String settings = '/settings';
  static const String settingsInvite = '/settings/invite';

  static const String devTokens = '/dev/tokens';
}
