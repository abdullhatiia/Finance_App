import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimaryButton extends StatelessWidget {
  final String? buttonText;
  final Color? buttonColor;
  final double? buttonHeight;
  final double? buttonWidth;
  final double? buttonRadius;
  final double? fontSize;
  final Color? textColor;
  final void Function()? onPress;
  const PrimaryButton({super.key, this.buttonText, this.buttonColor, this.buttonHeight, this.buttonWidth, this.buttonRadius, this.textColor, this.fontSize, this.onPress});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPress,
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor??AppColors.PrimaryColor,
        fixedSize: Size(buttonWidth??331.w, buttonHeight??56.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(buttonRadius??8.r)
        ),
        
      ),
      child: Text(
        buttonText??"",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: textColor?? Colors.white,
          fontSize: fontSize??16.sp
        ),
      ),  

    );
  }
}