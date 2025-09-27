import 'package:finance/core/theming&styling/app_styles.dart';
import 'package:finance/core/widgets/primary_button.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:finance/features/add_button/widgets/head_row_of_add.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddButton extends StatelessWidget {
  const AddButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            children: [
              HeadRowOfAdd(),
              HeightSpace(height: 24),

              Text(
                "If You Want To Add Card Click Here",
                style: AppStyles.mainHeadLineStyle,
              ),
              HeightSpace(height: 15),
              PrimaryButton(onPress: () {}, buttonText: 'Add'),
              HeightSpace(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
