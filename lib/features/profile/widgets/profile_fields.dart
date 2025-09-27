import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileFields extends StatelessWidget {
  final double? border;
  final String? labelText;
  final Widget? sufixicon;
  final double? width;
  final bool? isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const ProfileFields({ 
    super.key,
    this.controller,
    this.validator,
    this.border,
    this.labelText,
    this.sufixicon,
    this.width,
    this.isPassword,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 331.w,
      child: TextFormField(
        cursorColor: AppColors.PrimaryColor,
        decoration: InputDecoration(
          floatingLabelStyle: TextStyle(color: AppColors.PrimaryColor),
          labelText: labelText,
          focusColor: AppColors.PrimaryColor,
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.PrimaryColor),
          ),
        ),
      ),
    );
  }
}
