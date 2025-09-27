import 'package:finance/core/theming&styling/app_assets.dart';
import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeadBar extends StatelessWidget {
  const HeadBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
        children: [
          ClipOval(
            child: Container(
              width: 48.w,
              height: 48.w,
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: Image.asset(AppAssets.profile,fit: BoxFit.cover,),
            ),
          ),
          WidthSpace(width: 11),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Welcome back", style: AppStyles.grey12medium),
              HeightSpace(height: 2),
              Text("Abdullah Elaraby", style: AppStyles.black18meduimbold),
            ],
          ),
          Spacer(),
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              shape:BoxShape.circle,
              border: Border.all(color: Colors.grey.shade200)
            ),
            child: Icon(Icons.notifications,color: AppColors.PrimaryColor,),
          ),
        ],
      );
  }
}