import 'package:finance/core/routes/app_routes.dart';
import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return   Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  height: 41.h,
                  width: 41.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.r),
                    border: BoxBorder.all(color: Colors.grey.shade200)
                  ),
                  child: GestureDetector(
                    onTap: () {
                      GoRouter.of(context).pushNamed(AppRoutes.MainScreen);
                    },
                    child: Icon(
                      Icons.arrow_back_ios_new,color: AppColors.PrimaryColor,
                      ),
                  ),
                ),
              );
  }
}