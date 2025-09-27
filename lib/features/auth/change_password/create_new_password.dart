import 'package:finance/core/routes/app_routes.dart';
import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/app_text_field.dart';
import 'package:finance/core/widgets/back_button_widget.dart';
import 'package:finance/core/widgets/primary_button.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CreateNewPassword extends StatelessWidget {
  const CreateNewPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BackButtonWidget(),
              const HeightSpace(height: 28),
              Text("Create new password",style: AppStyles.mainHeadLineStyle,),
              const HeightSpace(height: 10),
              Text("Your new password must be unique from those\npreviously used.",
              style: AppStyles.grey16medium,
              ),
              const HeightSpace(height: 32),

              AppTextField(
                hintText: "New Password",
              ),
              const HeightSpace(height: 15),
              AppTextField(
                hintText: "Confirm Password",
              ),
              const HeightSpace(height: 38),
              PrimaryButton(
                onPress: () {
                  GoRouter.of(context).pushNamed(AppRoutes.ChangedPassword);
                },
                buttonText: "Reset Password",
              )
        
        
            ],
          ),
        ),
      ),
    );
  }
}