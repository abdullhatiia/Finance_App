import 'package:finance/core/theming&styling/app_assets.dart';
import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class RegisterRows extends StatelessWidget {
  const RegisterRows({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(width: 106.w, child: Divider()),
            WidthSpace(width: 12),
            Text(
              "Or Login With",
              style: AppStyles.black15meduimbold.copyWith(
                color: Color(0xff6A707C),
              ),
            ),
            WidthSpace(width: 12),

            SizedBox(width: 106.w, child: Divider()),
          ],
        ),
        HeightSpace(height: 11),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Align(
              child: Container(
                height: 56.h,
                width: 105.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22.r),
                  border: BoxBorder.all(color: Color(0xffE8ECF4)),
                ),

                child: SvgPicture.asset(
                  AppAssets.facebookIcon,
                  width: 12.w,
                  height: 24.h,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
            Align(
              child: Container(
                height: 56.h,
                width: 105.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22.r),
                  border: BoxBorder.all(color: Color(0xffE8ECF4)),
                ),

                child: SvgPicture.asset(
                  AppAssets.googleIcon,
                  width: 12.w,
                  height: 24.h,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
            Align(
              child: Container(
                height: 56.h,
                width: 105.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22.r),
                  border: BoxBorder.all(color: Color(0xffE8ECF4)),
                ),

                child: SvgPicture.asset(
                  AppAssets.appleIcon,
                  width: 12.w,
                  height: 24.h,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
