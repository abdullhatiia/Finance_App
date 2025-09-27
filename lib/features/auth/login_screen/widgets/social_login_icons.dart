import 'package:finance/core/theming&styling/app_assets.dart';
import 'package:finance/features/auth/login_screen/widgets/custom_icon_Button.dart';
import 'package:flutter/material.dart';

class SocialLoginIcons extends StatelessWidget {
  const SocialLoginIcons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomIconButton(onTap: () {}, iconPath: AppAssets.facebookIcon),
        CustomIconButton(onTap: () {}, iconPath: AppAssets.googleIcon),
        CustomIconButton(onTap: () {}, iconPath: AppAssets.appleIcon),
      ],
    );
  }
}
