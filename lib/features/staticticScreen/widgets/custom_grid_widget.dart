import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomGridWidget extends StatelessWidget {
  final String image;
  final String title;
  final String discription;
  const CustomGridWidget({
    super.key,
    required this.image,
    required this.title,
    required this.discription,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 156.w,
      height: 140.h,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.sp),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: Color(0xffECF1F6),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Image.asset(image)
            ),
            HeightSpace(height: 12),
            Text(title, style: AppStyles.black18meduimbold),
            HeightSpace(height: 6),
            Text(discription, style: AppStyles.grey12medium),
          ],
        ),
      ),
    );
  }
}
