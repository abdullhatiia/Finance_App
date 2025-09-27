import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomOrLoginWidget extends StatelessWidget {
  const CustomOrLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 106.w, child: Divider()),
        WidthSpace(width: 12),
        Text(
          "Or Login With",
          style: AppStyles.black15meduimbold.copyWith(color: Color(0xff6A707C)),
        ),
        WidthSpace(width: 12),

        SizedBox(width: 106.w, child: Divider()),
      ],
    );
  }
}
