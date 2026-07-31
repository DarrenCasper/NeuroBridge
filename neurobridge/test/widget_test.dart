import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:neurobridge/features/home/presentation/home_screen.dart';
import 'package:neurobridge/main.dart';

void main() {
  testWidgets('cold launch lands on the Beranda tab', (tester) async {
    await initializeDateFormatting('id_ID');
    await tester.pumpWidget(const ProviderScope(child: NeuroBridgeApp()));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Beranda'), findsWidgets);
  });
}
