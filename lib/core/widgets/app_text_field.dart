import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextField extends StatelessWidget {
  final double? border;
  final String? hintText;
  final Widget? sufixicon;
  final double? width;
  final bool? isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

   const AppTextField({super.key,
   this.controller,
   this.validator, 
   this.border,
    this.hintText,
     this.sufixicon, this.width, this.isPassword  });

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      width: width??331.w,
      child: TextFormField(
        controller: controller ,
        validator: validator,
        autofocus: false,
        obscureText: isPassword??false,
        
        cursorColor: AppColors.PrimaryColor,
        
        decoration: InputDecoration(
          
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: 15.sp,
            color: Color(0xff8391A1),
            fontWeight: FontWeight.w500,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: Color(0xffE8ECF4)),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 18.h,horizontal: 18.w),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: Color(0xff8391A1),width: 0.w),
          ),
          focusedBorder: OutlineInputBorder(
           borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: AppColors.PrimaryColor,width: 1.w),
          ),
          errorBorder: OutlineInputBorder(
           borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: Colors.red,width: 1.w),
          ),
          focusedErrorBorder: OutlineInputBorder(
           borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: Colors.red,width: 1.w),
          ),
          
          filled: true,
          fillColor: Color(0xffF7F8F9),
          focusColor: AppColors.PrimaryColor,
      
        ),
      ),
    );
  }
}