import 'package:finance/core/routes/app_routes.dart';
import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/app_text_field.dart';
import 'package:finance/core/widgets/back_button_widget.dart';
import 'package:finance/core/widgets/primary_button.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:  Padding(
          padding:  EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
          
            children: [
              BackButtonWidget(),
              HeightSpace(height:28 ),
              Text("Forgot Password?",style: AppStyles.mainHeadLineStyle,),
              HeightSpace(height:10 ),
              Text("Don't worry! It occurs. Please enter the email\naddress linked with your account."
              ,style: AppStyles.grey16medium,
              ),
              HeightSpace(height: 32),
              AppTextField(
                hintText: "Enter your email",
              ),
              HeightSpace(height: 38),
              PrimaryButton(
                onPress: (){},
                buttonText: "Send Code",
              ),
              HeightSpace(height: 361),
               GestureDetector(
                onTap: () {
                  GoRouter.of(context).pushNamed(AppRoutes.CreateNewPassword);
                },
                 child: Align(
                    alignment: Alignment.center,
                     child: RichText(text: TextSpan(
                      text: "Remember Password? ",
                      style: AppStyles.black15meduimbold.copyWith(color: Color(0xff6A707C)),
                      children: [
                        TextSpan(
                          text: "Create New Password",
                          style: AppStyles.black15meduimbold.copyWith(color: AppColors.PrimaryColor),
                        )
                      ]
                     )),
                   ),
               ),


              
              
              
            ],
          ),
        ),
      ),
    );
  }
}