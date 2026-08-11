import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:neurobridge/core/router/app_shell.dart';
import 'package:neurobridge/core/router/routes.dart';
import 'package:neurobridge/dev/tokens_gallery_screen.dart';
import 'package:neurobridge/features/calm_mode/presentation/calm_mode_screen.dart';
import 'package:neurobridge/features/emotion_cards/presentation/emotion_cards_screen.dart';
import 'package:neurobridge/features/home/presentation/home_screen.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';
import 'package:neurobridge/features/journal/presentation/journal_entry_detail_screen.dart';
import 'package:neurobridge/features/journal/presentation/journal_entry_form_screen.dart';
import 'package:neurobridge/features/journal/presentation/journal_screen.dart';
import 'package:neurobridge/features/progress/presentation/progress_screen.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

/// Builds the app's [GoRouter]. `StatefulShellRoute.indexedStack` keeps
/// each tab's own scroll position and navigation stack alive across
/// switches — Mode Tenang lives outside the shell as a full-screen push
/// reachable from every tab.
GoRouter buildAppRouter() {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: Routes.home,
    observers: [PosthogObserver()],
    routes: [
      GoRoute(
        path: Routes.devTokens,
        builder: (context, state) => const TokensGalleryScreen(),
      ),
      GoRoute(
        path: Routes.calm,
        builder: (context, state) => const CalmModeScreen(),
      ),
      GoRoute(
        path: Routes.journalNew,
        builder: (context, state) {
          return JournalEntryFormScreen(
            existingEntry: state.extra as JournalEntry?,
          );
        },
      ),
      GoRoute(
        path: Routes.journalDetail,
        builder: (context, state) {
          return JournalEntryDetailScreen(
            entryId: state.pathParameters['id']!,
          );
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.cards,
                builder: (context, state) => const EmotionCardsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.journal,
                builder: (context, state) => const JournalScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.progress,
                builder: (context, state) => const ProgressScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
