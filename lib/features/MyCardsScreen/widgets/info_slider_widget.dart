import 'package:finance/core/theming&styling/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InfoSliderWidget extends StatelessWidget {
  const InfoSliderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return   Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  height: 41.h,
                  width: 41.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.r),
                    border: BoxBorder.all(color: Colors.grey.shade200)
                  ),
                  child: GestureDetector(
                    onTap: () {
                    },
                    child: Image.asset(AppAssets.dots)
                  ),
                ),
              );
  }
}