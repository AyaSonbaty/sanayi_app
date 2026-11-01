import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/l10n_x.dart';
import 'core/locale/locale_provider.dart';
import 'core/network/providers.dart';
import 'core/router/app_router.dart';
import 'core/session/session_store.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/application/session_provider.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  // الجلسة المحفوظة (لو فيه) بتتقرا قبل أول شاشة، فالتطبيق يعرف إن المستخدم مسجّل ولا لأ.
  final session = SessionStore();
  await session.load();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        sessionStoreProvider.overrideWithValue(session),
      ],
      child: const SanayiApp(),
    ),
  );
}

class SanayiApp extends ConsumerWidget {
  const SanayiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final router = ref.watch(routerProvider);

    // بيتأكد مرة واحدة عند فتح التطبيق إن الجلسة المحفوظة لسه صالحة.
    ref.watch(sessionValidationProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
    );
  }
}