import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme_provider.dart';
import 'core/router/app_router.dart';
import 'l10n/app_localizations.dart';

class Jafa extends ConsumerWidget {
  const Jafa({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTheme = ref.watch(appThemeProvider);

    return MaterialApp.router(
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
      theme: currentTheme, // Theme được quản lý bởi Riverpod
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), // Tiếng Anh
        Locale('vi'), // Tiếng Việt
      ],
    );
  }
}