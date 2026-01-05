import 'package:flutter/material.dart';
import 'package:messenger/domain/constant/appcolors.dart';

class AppThemes {

  // 🌞 Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    scaffoldBackgroundColor: AppColors.scaffoldLight,

    // 🎨 Color Scheme
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryLight,
      onPrimary: AppColors.buttonTextLight,
      surface: AppColors.scaffoldLight,
      onSurface: AppColors.textLight,
    ),

    // 📝 Text Theme
    textTheme: const TextTheme(
      bodySmall: TextStyle(color: AppColors.textLight),
      bodyMedium: TextStyle(color: AppColors.textLight),
      bodyLarge: TextStyle(color: AppColors.textLight),
      titleLarge: TextStyle(
        color: AppColors.textLight,
        fontWeight: FontWeight.bold,
      ),
    ),

    // 🧭 AppBar Theme
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.scaffoldLight,
      foregroundColor: AppColors.textLight,
      elevation: 0,
    ),

    // 🔘 Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonLight,
        foregroundColor: AppColors.buttonTextLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),

    // ✏️ TextField Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.textFieldBgLight,
      hintStyle: const TextStyle(color: AppColors.hintTextLight),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.textFieldBorderLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: AppColors.primaryLight,
          width: 2,
        ),
      ),
    ),
  );

  // 🌙 Dark Theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    scaffoldBackgroundColor: AppColors.scaffoldDark,
    

    // 🎨 Color Scheme
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryDark,
      onPrimary: AppColors.buttonTextDark,
      surface: AppColors.scaffoldDark,
      onSurface: AppColors.textDark,
    ),

    // 📝 Text Theme
    textTheme: const TextTheme(
      bodySmall: TextStyle(color: AppColors.textDark),
      bodyMedium: TextStyle(color: AppColors.textDark),
      bodyLarge: TextStyle(color: AppColors.textDark),
      titleLarge: TextStyle(
        color: AppColors.textDark,
        fontWeight: FontWeight.bold,
      ),
    ),

    // 🧭 AppBar Theme
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.scaffoldDark,
      foregroundColor: AppColors.textDark,
      elevation: 0,
    ),

    // 🔘 Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonDark,
        foregroundColor: AppColors.buttonTextDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),

    // ✏️ TextField Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.textFieldBgDark,
      hintStyle: const TextStyle(color: AppColors.hintTextDark),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.textFieldBorderDark),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: AppColors.primaryDark,
          width: 2,
        ),
      ),
    ),
  );
}
