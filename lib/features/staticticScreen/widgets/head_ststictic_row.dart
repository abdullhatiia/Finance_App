import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/back_button_widget.dart';
import 'package:finance/features/MyCardsScreen/widgets/info_slider_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeadStsticticRow extends StatelessWidget {
  const HeadStsticticRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        BackButtonWidget(),
        Text(
          "Statictic",
          style: AppStyles.black15meduimbold.copyWith(fontSize: 18.sp),
        ),
        InfoSliderWidget(),

      ],
    );
  }
}
