import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:finance/core/theming&styling/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppStyles {
  static TextStyle mainHeadLineStyle = TextStyle(
    fontSize: 30.sp,
    fontWeight: FontWeight.bold,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.PrimaryColor,
  );
  static TextStyle subTitleLineStyle = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.PrimaryColor,
  );
  static TextStyle black16Semibold = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.blackColor,
  );

  static TextStyle grey12medium = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.greyColor,
  );
  static TextStyle grey16medium = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.greyColor,
  );
  static TextStyle black15meduimbold = TextStyle(
    fontSize: 15.sp,
    fontWeight: FontWeight.w600,
    fontFamily: AppFonts.mainFontName,

    color: Colors.black,
  );
  static TextStyle black18meduimbold = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    fontFamily: AppFonts.mainFontName,

    color: Colors.black,
  );
}
