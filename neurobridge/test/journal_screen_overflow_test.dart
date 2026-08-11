import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:neurobridge/core/theme/app_theme.dart';
import 'package:neurobridge/data/fixtures/seed_data.dart';
import 'package:neurobridge/features/child_profile/data/child_profile_providers.dart';
import 'package:neurobridge/features/journal/presentation/journal_entry_detail_screen.dart';
import 'package:neurobridge/features/journal/presentation/journal_entry_form_screen.dart';
import 'package:neurobridge/features/journal/presentation/journal_screen.dart';

class _FixedChildId extends SelectedChildId {
  _FixedChildId(this._childId);

  final String _childId;

  @override
  String build() => _childId;
}

void main() {
  Future<void> pumpAt(
    WidgetTester tester,
    Size size,
    double textScale, {
    required String initialLocation,
    required String childId,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: '/journal',
          builder: (context, state) => const JournalScreen(),
        ),
        GoRoute(
          path: '/journal/new',
          builder: (context, state) => const JournalEntryFormScreen(),
        ),
        GoRoute(
          path: '/journal/:id',
          builder: (context, state) {
            return JournalEntryDetailScreen(
              entryId: state.pathParameters['id']!,
            );
          },
        ),
        GoRoute(path: '/home', builder: (context, state) => const SizedBox()),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          selectedChildIdProvider.overrideWith(() => _FixedChildId(childId)),
        ],
        child: MaterialApp.router(
          theme: buildAppTheme(),
          routerConfig: router,
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(textScale)),
              child: child!,
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('Jurnal list survives 360x640 at 1.3x for Arka (dense)', (
    tester,
  ) async {
    await initializeDateFormatting('id_ID');
    await pumpAt(
      tester,
      const Size(360, 640),
      1.3,
      initialLocation: '/journal',
      childId: arkaId,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Jurnal list survives 430x932 at 1.3x for Arka (dense)', (
    tester,
  ) async {
    await initializeDateFormatting('id_ID');
    await pumpAt(
      tester,
      const Size(430, 932),
      1.3,
      initialLocation: '/journal',
      childId: arkaId,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Jurnal list survives 360x640 at 1.3x for Kirana (sparse)', (
    tester,
  ) async {
    await initializeDateFormatting('id_ID');
    await pumpAt(
      tester,
      const Size(360, 640),
      1.3,
      initialLocation: '/journal',
      childId: kiranaId,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Entry form survives 360x640 at 1.3x text scale', (
    tester,
  ) async {
    await initializeDateFormatting('id_ID');
    await pumpAt(
      tester,
      const Size(360, 640),
      1.3,
      initialLocation: '/journal/new',
      childId: arkaId,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Entry detail (with edit action) survives 360x640 at 1.3x', (
    tester,
  ) async {
    await initializeDateFormatting('id_ID');
    final entryId = seedJournalEntries
        .firstWhere((e) => e.childId == arkaId)
        .id;
    await pumpAt(
      tester,
      const Size(360, 640),
      1.3,
      initialLocation: '/journal/$entryId',
      childId: arkaId,
    );
    expect(tester.takeException(), isNull);
  });
}
