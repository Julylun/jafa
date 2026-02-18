import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jafa_multiplatform/app.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart'; // Import file sinh ra
import './l10n/app_localizations.dart';


void main() {
  runApp(const ProviderScope(
    child: Jafa(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
// ... trong MaterialApp
    return MaterialApp(
      title: 'Jafa',
      localizationsDelegates: const [
        AppLocalizations.delegate, // Delegate chính của App
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), // Tiếng Anh
        Locale('vi'), // Tiếng Việt
      ],
      home: const Scaffold(body: Center(child: Text("Jafa App"))),
    );
  }
}
