import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:finance/core/theming&styling/app_fonts.dart';
import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.whiteColor,
    primaryColor: AppColors.PrimaryColor,
    fontFamily: AppFonts.mainFontName,
    textTheme: TextTheme(
      titleLarge: AppStyles.mainHeadLineStyle,
      titleMedium: AppStyles.subTitleLineStyle,
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: AppColors.PrimaryColor,
      disabledColor: AppColors.SacondaryColor,
    ),
  );
}
