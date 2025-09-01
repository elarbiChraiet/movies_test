import 'package:flutter/material.dart';

class AppConfig {
  final ThemeMode themeMode;
  final Locale locale;

  AppConfig({required this.themeMode, required this.locale});

  bool get isDark => themeMode == ThemeMode.dark;
  bool get isLight => themeMode == ThemeMode.light;
  bool get isSystem => themeMode == ThemeMode.system;

  IconData get icon => isDark
      ? Icons.dark_mode
      : isLight
      ? Icons.light_mode
      : Icons.auto_mode;

  AppConfig copyWith({ThemeMode? themeMode, Locale? locale}) =>
      AppConfig(themeMode: themeMode ?? this.themeMode, locale: locale ?? this.locale);
}
