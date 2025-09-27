import 'package:finance/core/routes/app_routes.dart';
import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/back_button_widget.dart';
import 'package:finance/core/widgets/primary_button.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final formkey = GlobalKey<FormState>();
  late TextEditingController pinCodeController;
  @override
  void initState() {
    pinCodeController = TextEditingController();
    super.initState();
    pinCodeController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BackButtonWidget(),
              HeightSpace(height: 28),
              Text("OTP Verification", style: AppStyles.mainHeadLineStyle),
              HeightSpace(height: 10),
              Text(
                "Enter the verification code we just sent on your email address.",
                style: AppStyles.grey16medium,
              ),
              HeightSpace(height: 32),
              Form(
                key: formkey,
                child: PinCodeTextField(
                  appContext: context,
                  controller: pinCodeController,
                  keyboardType: TextInputType.number,
                  textStyle: TextStyle(
                    color: AppColors.PrimaryColor,
                    fontSize: 22.sp,
                  ),
                  length: 4,
                  obscureText: false,
                  pinTheme: PinTheme(
                    inactiveColor: Colors.grey.shade200,
                    inactiveFillColor: Colors.grey.shade200,
                    activeColor: AppColors.PrimaryColor,
                    disabledColor: Colors.grey.shade200,
                    fieldHeight: 60.h,
                    fieldWidth: 70.w,
                    selectedFillColor: AppColors.whiteColor,
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(8.r),
                    activeFillColor: Colors.white,
                  ),
                  // onCompleted: (v) {
                  //   print("Completed");
                  // },
                ),
              ),
              HeightSpace(height: 38),
              PrimaryButton(
                onPress: () {
                  GoRouter.of(context).pushNamed(AppRoutes.LoginScreen);
                },
                buttonText: "Verify",
              ),
              HeightSpace(height: 357),
              Align(
                alignment: Alignment.center,
                child: RichText(
                  text: TextSpan(
                    text: "Didn’t received code?",
                    style: AppStyles.black15meduimbold.copyWith(
                      color: Color(0xff6A707C),
                    ),
                    children: [
                      TextSpan(
                        text: "Resend",
                        style: AppStyles.black15meduimbold.copyWith(
                          color: AppColors.PrimaryColor,
                        ),
                      ),
                    ],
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
