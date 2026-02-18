import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../features/diagram/presentation/theme/diagram_theme.dart';

// Định nghĩa các loại theme
enum AppThemeType { light, dark, blueprint }

class AppThemeNotifier extends StateNotifier<ThemeData> {
  AppThemeNotifier() : super(_lightTheme);

  // Định nghĩa sẵn các bộ ThemeData
  static final _lightTheme = ThemeData.light().copyWith(
    extensions: [DiagramTheme.light],
  );

  static final _darkTheme = ThemeData.dark().copyWith(
    extensions: [DiagramTheme.dark],
  );

  // Theme Blueprint (Bản vẽ kỹ thuật)
  static final _blueprintTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: const Color(0xFF0D47A1), // Màu nền xanh đậm
    colorScheme: const ColorScheme.dark(
      surface: Color(0xFF1565C0), // Màu menu
    ),
    extensions: [DiagramTheme.blueprint],
  );

  void setLight() => state = _lightTheme;
  void setDark() => state = _darkTheme;
  void setBlueprint() => state = _blueprintTheme;

  void toggleTheme(AppThemeType type) {
    switch (type) {
      case AppThemeType.light:
        setLight();
        break;
      case AppThemeType.dark:
        setDark();
        break;
      case AppThemeType.blueprint:
        setBlueprint();
        break;
    }
  }
}

// Khai báo Provider toàn cục
final appThemeProvider = StateNotifierProvider<AppThemeNotifier, ThemeData>((ref) {
  return AppThemeNotifier();
});
