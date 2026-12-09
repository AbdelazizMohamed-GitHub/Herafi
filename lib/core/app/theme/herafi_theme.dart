import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';

class HerafiTheme {
  static final ThemeData lightTheme = ThemeData.light().copyWith(
    primaryColor: HerafiColors.darkBlueColor,
    scaffoldBackgroundColor: HerafiColors.background,
    colorScheme: const ColorScheme.light(
      primary: HerafiColors.darkBlueColor,
      onPrimary: Colors.white,
      secondary: HerafiColors.goldColor,
      onSecondary: Colors.black,
      surface: Colors.white,
      onSurface: HerafiColors.darkBlueColor,
      error: Colors.red,
    ),
    appBarTheme: const AppBarTheme(
      iconTheme: IconThemeData(color: Colors.white),
      backgroundColor: HerafiColors.darkBlueColor,
      centerTitle: true,
      titleTextStyle: HerafiStyles.text26BoldWhite,
    ),
  );
  static final ThemeData darkTheme = ThemeData.dark().copyWith(
    primaryColor: const Color(0xFF8FA8C8),
    scaffoldBackgroundColor: const Color(0xFF121212),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF8FA8C8),
      onPrimary: Colors.black,
      secondary: HerafiColors.goldColor,
      onSecondary: Colors.black,
      surface: Color(0xFF1E1E1E),
      onSurface: Colors.white,
      error: Color(0xFFFF6B6B),
    ),
    appBarTheme: const AppBarTheme(
      iconTheme: IconThemeData(color: Colors.white),
      backgroundColor: Color(0xFF1E1E1E),
      centerTitle: true,
      titleTextStyle: HerafiStyles.text26BoldWhite,
    ),
  );

  static bool isLightTheme(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light;
}
