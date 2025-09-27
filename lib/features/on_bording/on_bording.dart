import 'package:finance/core/routes/app_routes.dart';
import 'package:finance/core/theming&styling/app_assets.dart';
import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/primary_button.dart';
import 'package:finance/core/widgets/primary_outline_button.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OnBording extends StatelessWidget {
  const OnBording({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image(
              image: AssetImage(AppAssets.onBording),
              width: double.infinity,
              height: 570.h,
              fit: BoxFit.fill,
            ),
            HeightSpace(height: 21),
            PrimaryButton(
              buttonText: "Login",
              onPress: () {
                context.pushNamed(AppRoutes.LoginScreen);
              },
            ),
            HeightSpace(height: 15),
            PrimaryOutlineButton(
              buttonText: "Register",
              onPress: () {
                context.pushNamed(AppRoutes.RegisterScreen);
              },
            ),
            HeightSpace(height: 45),

            TextButton(
              onPressed: () {
                context.push(
                  Scaffold(body: Column(children: [Text("hallo")])) as String,
                );
              },
              child: Text(
                "Continue as a guest",
                style: AppStyles.black15meduimbold.copyWith(
                  color: Color(0xff202955),
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
