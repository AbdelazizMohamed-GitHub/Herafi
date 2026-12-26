import 'package:flutter/material.dart';
import 'package:elbalad_app/core/app/theme/app_colors.dart';
import 'package:elbalad_app/core/app/theme/app_style.dart';

class AppTheme {
  static OutlineInputBorder _border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color, width: width),
      );

  static ThemeData get light => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryColor,
      primary: AppColors.primaryColor,
      error: AppColors.errorColor,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.primaryColor,
      centerTitle: true,
      titleTextStyle: AppStyles.text26BoldWhite,
      leadingWidth: 30,
      foregroundColor: Colors.white,
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardColor,
      surfaceTintColor: Colors.transparent,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      iconColor: Colors.black,
      filled: true,
      fillColor: AppColors.containerColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: _border(AppColors.borderColor),
      enabledBorder: _border(AppColors.borderColor),
      disabledBorder: _border(AppColors.borderColor),
      focusedBorder: _border(AppColors.primaryColor, 1.5),
      errorBorder: _border(AppColors.errorColor),
      focusedErrorBorder: _border(AppColors.errorColor, 1.5),
      errorStyle: const TextStyle(color: AppColors.errorColor, fontSize: 12),
    ),
  );
}
