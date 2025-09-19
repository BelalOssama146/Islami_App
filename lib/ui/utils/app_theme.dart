import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_style.dart';

abstract class AppTheme {
  static ThemeData lightMode = ThemeData(
    scaffoldBackgroundColor: AppColors.transparent,
    primaryColor: AppColors.primaryColor,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: AppStyle.appBarStyle,
    ),
    textTheme: TextTheme(
      labelLarge: AppStyle.appBarStyle,
      bodyLarge: AppStyle.titlesStyle,
    ),
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primaryColor,
      onPrimary: AppColors.primaryColor,
      secondary: AppColors.aceentColor,
      onSecondary: AppColors.primaryColor,
      error: Colors.red,
      onError: Colors.red,
      surface: AppColors.transparent,
      onSurface: AppColors.transparent,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.primaryColor,
      selectedItemColor: AppColors.black,
      unselectedItemColor: AppColors.white,
      showSelectedLabels: true,
      selectedIconTheme: IconThemeData(size: 30),
      unselectedIconTheme: IconThemeData(size: 25),
      selectedLabelStyle: TextStyle(fontSize: 16),
      unselectedLabelStyle: TextStyle(fontSize: 14),
    ),
    dividerTheme: DividerThemeData(
      color: AppColors.primaryColor,
      thickness: 3,
      space: 3,
    ),
    dividerColor: AppColors.primaryColor,
    switchTheme: SwitchThemeData(
      trackColor: WidgetStateProperty.all(AppColors.black),
      thumbColor: WidgetStateProperty.all(AppColors.white),
    ),
  );

  static ThemeData darkMode = ThemeData(
    scaffoldBackgroundColor: AppColors.transparent,
    primaryColor: AppColors.darkBlue,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: AppStyle.appBarStyle.copyWith(color: AppColors.white),
    ),
    textTheme: TextTheme(
      labelLarge: AppStyle.appBarDarkStyle.copyWith(
        color: AppColors.white,
        fontWeight: FontWeight.w300,
      ),
      bodyLarge: AppStyle.titlesStyle.copyWith(
        color: AppColors.white,
        fontWeight: FontWeight.w300,
      ),
    ),
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.darkBlue,
      onPrimary: AppColors.darkBlue,
      secondary: AppColors.yellow,
      onSecondary: AppColors.yellow,
      error: Colors.red,
      onError: Colors.red,
      surface: AppColors.transparent,
      onSurface: AppColors.transparent,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkBlue,
      selectedItemColor: Colors.yellow,
      unselectedItemColor: AppColors.white,
      showSelectedLabels: true,
      selectedIconTheme: IconThemeData(size: 30),
      unselectedIconTheme: IconThemeData(size: 25),
      selectedLabelStyle: TextStyle(fontSize: 16),
      unselectedLabelStyle: TextStyle(fontSize: 14),
    ),
    dividerTheme: DividerThemeData(
      color: AppColors.yellow,
      thickness: 3,
      space: 3,
    ),
    dividerColor: AppColors.yellow,
    switchTheme: SwitchThemeData(
      trackColor: WidgetStateProperty.all(Colors.grey),
      thumbColor: WidgetStateProperty.all(AppColors.yellow),
    ),
  );
}
