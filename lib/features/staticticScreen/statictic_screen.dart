import 'package:finance/core/theming&styling/app_assets.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:finance/features/staticticScreen/widgets/custom_grid_widget.dart';
import 'package:finance/features/staticticScreen/widgets/fi_chard_widget.dart';
import 'package:finance/features/staticticScreen/widgets/head_ststictic_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StaticticScreen extends StatelessWidget {
  const StaticticScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(12.sp),
          child: Column(
            children: [
              HeadStsticticRow(),
              HeightSpace(height: 22),

              FiChardWidget(),
              HeightSpace(height: 16),
              Expanded(
                child: GridView(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15.w
                  ),
                  children: [
                    CustomGridWidget(
                      image: AppAssets.uploud,
                      title: "123334 EG",
                      discription: "income",
                    ),
                    CustomGridWidget(
                      image: AppAssets.downloud,
                      title: "134753 EG",
                      discription: "outcome",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
