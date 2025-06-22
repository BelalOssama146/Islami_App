import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract class AppStyle{
  static const TextStyle appBarStyle = TextStyle(
      fontSize: 30,fontWeight: FontWeight.bold, color: AppColors.aceentColor);
  static const TextStyle titlesStyle = TextStyle(
      fontSize: 25,fontWeight: FontWeight.w600, color: AppColors.aceentColor);
}