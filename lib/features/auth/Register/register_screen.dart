import 'package:finance/core/routes/app_routes.dart';
import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/primary_button.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:finance/features/auth/Register/widgets/register_fields.dart';
import 'package:finance/features/auth/Register/widgets/register_rows.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 41.h,
                width: 41.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.r),
                  border: BoxBorder.all(color: Colors.grey.shade200),
                ),
                child: GestureDetector(
                  onTap: () {
                    context.pop();
                  },
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    color: AppColors.PrimaryColor,
                  ),
                ),
              ),

              HeightSpace(height: 28),
              Text(
                "Hello! Register to get\nstarted",
                style: AppStyles.mainHeadLineStyle,
              ),
              HeightSpace(height: 30),
              RegisterFields(),
              HeightSpace(height: 30),
              PrimaryButton(
                buttonText: "Register",
                onPress: () {
                  GoRouter.of(context).pushNamed(AppRoutes.VerifyOtpScreen);
                },
              ),
              HeightSpace(height: 30),
              //Login Rows is here[row, facebooh, google, apple]
              RegisterRows(),
              HeightSpace(height: 54),

              GestureDetector(
                onTap: () {
                  GoRouter.of(context).pushNamed(AppRoutes.LoginScreen);
                },
                child: Align(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                      text: " have an account? ",
                      style: AppStyles.black15meduimbold.copyWith(
                        color: Color(0xff6A707C),
                      ),
                      children: [
                        TextSpan(
                          text: "Login Now",
                          style: AppStyles.black15meduimbold.copyWith(
                            color: AppColors.PrimaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
