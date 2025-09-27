import 'package:finance/core/routes/app_routes.dart';
import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/back_button_widget.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:finance/features/auth/login_screen/widgets/custom_or_login_widget.dart';
import 'package:finance/features/auth/login_screen/widgets/login_fields.dart';
import 'package:finance/features/auth/login_screen/widgets/social_login_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BackButtonWidget(),
                HeightSpace(height: 28),
                Text(
                  "Welcome back!\n Again!",
                  style: AppStyles.mainHeadLineStyle,
                ),
                HeightSpace(height: 30),
                //Field of[Email, Password, forgetPassword] in this widget
                const LoginFieldsAndButton(),

                HeightSpace(height: 35),

                CustomOrLoginWidget(),

                HeightSpace(height: 11),
                //Login Rows is here[row, facebooh, google, apple]
                SocialLoginIcons(),

                GestureDetector(
                  onTap: () {
                    GoRouter.of(context).pushNamed(AppRoutes.RegisterScreen);
                  },
                  child: Align(
                    alignment: Alignment.center,
                    child: RichText(
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: AppStyles.black15meduimbold.copyWith(
                          color: Color(0xff6A707C),
                        ),
                        children: [
                          TextSpan(
                            text: "Register Now",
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
      ),
    );
  }
}
