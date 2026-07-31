import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:neurobridge/core/theme/app_theme.dart';
import 'package:neurobridge/data/fixtures/seed_data.dart';
import 'package:neurobridge/features/child_profile/data/child_profile_providers.dart';
import 'package:neurobridge/features/home/presentation/home_screen.dart';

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
    String? childId,
  }) async {
    await tester.binding.setSurfaceSize(size);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          if (childId != null)
            selectedChildIdProvider.overrideWith(() => _FixedChildId(childId)),
        ],
        child: MaterialApp(
          theme: buildAppTheme(),
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(textScale)),
              child: child!,
            );
          },
          home: const HomeScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'Beranda survives 360x640 at 1.3x text scale for Arka (dense data)',
    (tester) async {
      await initializeDateFormatting('id_ID');
      await pumpAt(tester, const Size(360, 640), 1.3, childId: arkaId);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Beranda survives 360x640 at 1.3x text scale for Kirana (sparse data)',
    (tester) async {
      await initializeDateFormatting('id_ID');
      await pumpAt(tester, const Size(360, 640), 1.3, childId: kiranaId);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Beranda survives 430x932 at 1.3x text scale', (tester) async {
    await initializeDateFormatting('id_ID');
    await pumpAt(tester, const Size(430, 932), 1.3, childId: arkaId);
    expect(tester.takeException(), isNull);
  });
}
