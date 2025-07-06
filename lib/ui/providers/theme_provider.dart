import 'package:flutter/material.dart';
import 'package:islami_app/ui/utils/app_assets.dart';
import 'package:islami_app/ui/utils/app_colors.dart';
import 'package:islami_app/ui/utils/app_style.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode currentTheme = ThemeMode.light;

  bool get isDarkThemeEnabled => currentTheme == ThemeMode.dark;

  Future<void> getTheme() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? isDark = prefs.getBool('isdark');
    if (isDark != null) {
      if (isDark == true) {
        currentTheme = isDark ? ThemeMode.dark : ThemeMode.light;
      } else {
        currentTheme = ThemeMode.light;
      }
    }
    notifyListeners();
  }

  Future<void> newTheme(ThemeMode themeMode) async {
    currentTheme = themeMode;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isdark', themeMode == ThemeMode.dark);
    notifyListeners();
  }

  Color get primaryNavigationBar =>
      isDarkThemeEnabled ? AppColors.darkBlue : AppColors.primaryColor;

  String get mainBackground =>
      isDarkThemeEnabled ? AppAssets.darkBackground : AppAssets.lightBackground;

  String get mainHeadSebha => isDarkThemeEnabled
      ? AppAssets.headSebhaDarkLogo
      : AppAssets.headSebhaLogo;

  String get mainBodySebha => isDarkThemeEnabled
      ? AppAssets.bodySebhaDarkLogo
      : AppAssets.bodySebhaLogo;

  String get splashScreen =>
      isDarkThemeEnabled ? AppAssets.splashDark : AppAssets.splash;

  Color get vertDivider =>
      isDarkThemeEnabled ? AppColors.yellow : AppColors.primaryColor;

  Color get backContent =>
      isDarkThemeEnabled ? AppColors.darkBlue : AppColors.white;

  Color get colorIcons =>
      isDarkThemeEnabled ? AppColors.yellow : AppColors.primaryColor;

  Color get counterbackContainer =>
      isDarkThemeEnabled ? AppColors.darkBlue : AppColors.primaryColor;

  TextStyle get appBarStyle =>
      isDarkThemeEnabled ? AppStyle.appBarDarkStyle : AppStyle.appBarStyle;

  TextStyle get titlesStyle =>
      isDarkThemeEnabled ? AppStyle.titlesDarkStyle : AppStyle.titlesStyle;

  TextStyle get titlesContentStyle => isDarkThemeEnabled
      ? AppStyle.titlesContentDarkStyle
      : AppStyle.titlesContentStyle;

  Color get azkarbackContainer =>
      isDarkThemeEnabled ? AppColors.yellow : AppColors.primaryColor;

  Color get azkartitle =>
      isDarkThemeEnabled ? AppColors.aceentColor : AppColors.white;
}
