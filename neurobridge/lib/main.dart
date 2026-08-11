import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:neurobridge/core/router/app_router.dart';
import 'package:neurobridge/core/theme/app_theme.dart';
import 'package:neurobridge/posthog/posthog.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

final GoRouter _appRouter = buildAppRouter();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupPostHog();
  await initializeDateFormatting('id_ID');
  runApp(const ProviderScope(child: NeuroBridgeApp()));
}

class NeuroBridgeApp extends StatelessWidget {
  const NeuroBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return PostHogWidget(
      child: MaterialApp.router(
        title: 'NeuroBridge',
        theme: buildAppTheme(),
        routerConfig: _appRouter,
      ),
    );
  }
}
