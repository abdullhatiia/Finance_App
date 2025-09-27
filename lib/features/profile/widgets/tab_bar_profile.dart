import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/back_button_widget.dart';
import 'package:finance/features/profile/widgets/edit_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabBarProfile extends StatelessWidget {
  const TabBarProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        BackButtonWidget(),
        Text(
          "My Profile",
          style: AppStyles.black15meduimbold.copyWith(fontSize: 18.sp),
        ),
        EditProfile(),
      ],
    );
  }
}
