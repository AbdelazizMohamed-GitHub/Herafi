import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._prefs) : super(const SettingsState()) {
    final themeName = _prefs.getString('theme_mode');
    final languageCode = _prefs.getString('language_code');
    emit(
      SettingsState(
        themeMode: themeName == 'dark' ? ThemeMode.dark : ThemeMode.light,
        locale: Locale(languageCode == 'en' ? 'en' : 'ar'),
      ),
    );
  }

  final SharedPreferences _prefs;

  Future<void> setThemeMode(ThemeMode themeMode) async {
    emit(state.copyWith(themeMode: themeMode));
    await _prefs.setString(
      'theme_mode',
      themeMode == ThemeMode.dark ? 'dark' : 'light',
    );
  }

  Future<void> setLocale(Locale locale) async {
    emit(state.copyWith(locale: locale));
    await _prefs.setString('language_code', locale.languageCode);
    await FirebaseAuth.instance.setLanguageCode(locale.languageCode);
  }
}
