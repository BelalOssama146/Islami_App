import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract class AppStyle{
  static const TextStyle appBarStyle = TextStyle(
      fontSize: 27, fontWeight: FontWeight.bold, color: AppColors.aceentColor);
  static const TextStyle titlesStyle = TextStyle(
      fontSize: 22, fontWeight: FontWeight.w300, color: AppColors.aceentColor);
  static const TextStyle titlesContentStyle = TextStyle(
      fontSize: 22, fontWeight: FontWeight.w300, color: AppColors.black);

  ///
  /// dark theme:
  static const TextStyle appBarDarkStyle = TextStyle(
      fontSize: 27, fontWeight: FontWeight.bold, color: AppColors.white);
  static const TextStyle titlesDarkStyle = TextStyle(
      fontSize: 22, fontWeight: FontWeight.w300, color: AppColors.white);
  static const TextStyle titlesContentDarkStyle = TextStyle(
      fontSize: 22, fontWeight: FontWeight.w300, color: AppColors.yellow);

}