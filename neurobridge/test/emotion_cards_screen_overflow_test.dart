import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:neurobridge/core/theme/app_theme.dart';
import 'package:neurobridge/data/fixtures/seed_data.dart';
import 'package:neurobridge/features/emotion_cards/presentation/emotion_cards_screen.dart';
import 'package:neurobridge/features/emotion_cards/widgets/add_emotion_card_sheet.dart';
import 'package:neurobridge/features/emotion_cards/widgets/emotion_card_detail_sheet.dart';

void main() {
  Future<void> pumpAt(WidgetTester tester, Size size, double textScale) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final router = GoRouter(
      initialLocation: '/cards',
      routes: [
        GoRoute(
          path: '/cards',
          builder: (context, state) => const EmotionCardsScreen(),
        ),
        GoRoute(path: '/home', builder: (context, state) => const SizedBox()),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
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

  testWidgets('Kartu Emosi grid survives 360x640 at 1.3x text scale', (
    tester,
  ) async {
    await initializeDateFormatting('id_ID');
    await pumpAt(tester, const Size(360, 640), 1.3);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Kartu Emosi grid survives 430x932 at 1.3x text scale', (
    tester,
  ) async {
    await initializeDateFormatting('id_ID');
    await pumpAt(tester, const Size(430, 932), 1.3);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Emotion card detail sheet survives 360x640 at 1.3x scale', (
    tester,
  ) async {
    await initializeDateFormatting('id_ID');
    await pumpAt(tester, const Size(360, 640), 1.3);
    final card = seedEmotionCards.first;
    final context = tester.element(find.byType(EmotionCardsScreen));
    unawaited(showEmotionCardDetailSheet(context, card));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('Add emotion card sheet survives 360x640 at 1.3x scale', (
    tester,
  ) async {
    await initializeDateFormatting('id_ID');
    await pumpAt(tester, const Size(360, 640), 1.3);
    final context = tester.element(find.byType(EmotionCardsScreen));
    unawaited(showAddEmotionCardSheet(context));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
