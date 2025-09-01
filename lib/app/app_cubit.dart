import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../l10n/app_localizations.dart';
import 'config/app_config.dart';

class AppCubit extends Cubit<AppConfig> {
  AppCubit()
    : super(AppConfig(themeMode: ThemeMode.system, locale: AppLocalizations.supportedLocales.last));

  void setLightTheme() => emit(state.copyWith(themeMode: ThemeMode.light));
  void setDarkTheme() => emit(state.copyWith(themeMode: ThemeMode.dark));
  void setSystemTheme() => emit(state.copyWith(themeMode: ThemeMode.system));

  void setLocale(Locale locale) => emit(state.copyWith(locale: locale));

  void onThemeChanged(ThemeMode mode) => switch (mode) {
    ThemeMode.light => setLightTheme(),
    ThemeMode.dark => setDarkTheme(),
    ThemeMode.system => setSystemTheme(),
  };
}
