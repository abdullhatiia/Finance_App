import 'package:finance/core/theming&styling/app_assets.dart';
import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardsCarousel extends StatelessWidget {
  final String nameCard;
  final int money;
  final String numberCard;
  final String date;
  const CardsCarousel({
    super.key,
    required this.nameCard,
    required this.money,
    required this.numberCard,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 327.w,
          height: 179.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            color: AppColors.PrimaryColor,
          ),
        ),
        Positioned(
          top: 62.sp,
          left: -70.sp,
          right: 9.sp,
          child: Image.asset(AppAssets.layer2, width: 277.w, height: 277.h),
        ),
        Positioned(
          top: 124.sp,
          left: -17.sp,
          right: 71.sp,
          child: Image.asset(AppAssets.layer1, width: 153.w, height: 153.h),
        ),
        Positioned(
          top: 24.sp,
          left: 24.sp,
          right: 138.sp,
          child: Text(
            nameCard,
            style: AppStyles.grey12medium.copyWith(color: Colors.white),
          ),
        ),
        Positioned(
          top: 62.sp,
          left: 24.sp,
          child: Text(
            "Balance",
            style: AppStyles.grey12medium.copyWith(
              color: Color(0xffFDFDFD).withOpacity(.2),
              fontSize: 14.sp,
            ),
          ),
        ),
        Positioned(
          top: 92.sp,
          left: 24.sp,
          child: Text(
            "$money EG",
            style: AppStyles.black16Semibold.copyWith(
              color: Color(0xffFDFDFD),
              fontSize: 24.sp,
            ),
          ),
        ),
        Positioned(
          top: 138.sp,
          left: 24.sp,
          child: Text(
            numberCard,
            style: AppStyles.black16Semibold.copyWith(
              color: Color(0xffFDFDFD).withOpacity(.2),
              fontSize: 16.sp,
            ),
          ),
        ),
        Positioned(
          top: 140.sp,
          left: 265.sp,
          child: Text(
            date,
            style: AppStyles.black16Semibold.copyWith(
              color: Color(0xffFDFDFD).withOpacity(.2),
              fontSize: 12.sp,
            ),
          ),
        ),
      ],
    );
  }
}
