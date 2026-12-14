import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._prefs) : super(const SettingsState()) {
    final themeName = _prefs.getString('theme_mode');
    emit(
      SettingsState(
        themeMode: themeName == 'dark' ? ThemeMode.dark : ThemeMode.light,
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
}
