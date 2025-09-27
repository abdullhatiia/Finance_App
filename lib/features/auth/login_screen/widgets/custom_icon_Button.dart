import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomIconButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String iconPath;
  const CustomIconButton({super.key, this.onTap, required this.iconPath});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
                  iconPath,
                  width: 12.w,
                  height: 24.h,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
          ],
        ),
        HeightSpace(height: 120),
      ],
    );
  }
}
