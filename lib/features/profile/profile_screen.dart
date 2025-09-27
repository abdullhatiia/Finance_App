import 'package:finance/core/theming&styling/app_assets.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:finance/features/profile/widgets/profile_fields.dart';
import 'package:finance/features/profile/widgets/tab_bar_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TabBarProfile(),
              HeightSpace(height: 39),
              Center(
                child: ClipOval(
                  child: Container(
                    width: 100.w,
                    height: 100.w,
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    child: Image.asset(AppAssets.profile, fit: BoxFit.cover),
                  ),
                ),
              ),
              HeightSpace(height: 30),
              ProfileFields(labelText: "Full Name"),

              HeightSpace(height: 30),
              ProfileFields(labelText: "Email"),
              HeightSpace(height: 30),
              ProfileFields(labelText: "Phone Number"),
              HeightSpace(height: 30),
              ProfileFields(labelText: "Address"),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
