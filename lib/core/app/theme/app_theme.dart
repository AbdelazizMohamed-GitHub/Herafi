import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/theme/app_style.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.primaryColor,
      centerTitle: true,
      titleTextStyle: AppStyles.text26BoldWhite,
      leadingWidth: 30,
      foregroundColor: Colors.white,
    ),
  );
}
