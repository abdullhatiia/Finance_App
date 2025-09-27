import 'package:finance/core/routes/app_routes.dart';
import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:finance/core/theming&styling/app_fonts.dart';
import 'package:finance/core/widgets/app_text_field.dart';
import 'package:finance/core/widgets/primary_button.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginFieldsAndButton extends StatefulWidget {
  const LoginFieldsAndButton({super.key});

  @override
  State<LoginFieldsAndButton> createState() => _LoginFieldsAndButtonState();
}

class _LoginFieldsAndButtonState extends State<LoginFieldsAndButton> {
  final formkey = GlobalKey<FormState>();
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formkey,
      child: Column(
        children: [
          AppTextField(
            hintText: "Enter your Email",
            controller: emailController,
            validator: (value) {
              if (value!.isEmpty) {
                return "Enter Your Email";
              } else {
                return null;
              }
            },
          ),
          const HeightSpace(height: 15),

          AppTextField(
            hintText: "Enter your Password",
            controller: passwordController,
            validator: (value) {
              if (value!.isEmpty) {
                return "Enter Your Password";
              }
              if (value.length < 8) {
                return "Password must be at least 8 characters";
              } else {
                return null;
              }
            },
            sufixicon: Icon(
              Icons.remove_red_eye_outlined,
              color: AppColors.greyColor,
              size: 20.sp,
            ),
          ),
          const HeightSpace(height: 15),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                GoRouter.of(context).pushNamed(AppRoutes.ForgetPassword);
              },
              child: Text(
                "Forget Password?",
                style: TextStyle(
                  fontFamily: AppFonts.mainFontName,
                  color: AppColors.greyColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
          PrimaryButton(
            buttonText: "Login",
            onPress: () {
                GoRouter.of(context).pushNamed(AppRoutes.MainScreen);


            },
          ),
        ],
      ),
    );
  }
}
