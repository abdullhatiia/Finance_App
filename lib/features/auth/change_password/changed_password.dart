import 'package:finance/core/routes/app_routes.dart';
import 'package:finance/core/theming&styling/app_assets.dart';
import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/primary_button.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ChangedPassword extends StatelessWidget {
  const ChangedPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppAssets.StickerIcon),
              HeightSpace(height: 35),
              Text("Password Changed!",style: AppStyles.mainHeadLineStyle,
              textAlign: TextAlign.center,
              ),
              HeightSpace(height: 8),
              Text("Your password has been changed successfully.",
              textAlign: TextAlign.center,
              style: AppStyles.grey16medium,),
              HeightSpace(height: 40),
              PrimaryButton(
                onPress: () {
                  GoRouter.of(context).pushNamed(AppRoutes.LoginScreen);
                },
                buttonText: "Back To Login",
              )
            ],
          ),
        ),
      ),
    );
  }
}