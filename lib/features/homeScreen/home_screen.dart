import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:finance/core/theming&styling/app_assets.dart';
import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:finance/features/homeScreen/widgets/carousel_item_widget.dart';
import 'package:finance/features/homeScreen/widgets/custom_gridview_widget.dart';
import 'package:finance/features/homeScreen/widgets/head_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            children: [
              HeightSpace(height: 19),
              HeadBar(),
              HeightSpace(height: 24),
              CarouselSlider(
                options: CarouselOptions(
                  height: 263.h,
                  viewportFraction: .6.w,
                  padEnds: true,
                  enlargeCenterPage: true,
                  initialPage: currentPage,
                  onPageChanged: (index, reason) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                ),
                items: [
                  CarouselItemWidget(
                    nameCard: "CIB",
                    money: 25000,
                    numberCard: "12345678987654",
                    date: "25/6",
                  ),
                  CarouselItemWidget(
                    nameCard: "QNB",
                    money: 49999,
                    numberCard: "3456787654543",
                    date: "25/6",
                  ),
                  CarouselItemWidget(
                    nameCard: "SAIB",
                    money: 45667,
                    numberCard: "3456787654543",
                    date: "25/6",
                  ),
                  CarouselItemWidget(
                    nameCard: "AHLY",
                    money: 34523,
                    numberCard: "3245436758798",
                    date: "25/6",
                  ),
                ],
              ),
              DotsIndicator(
                dotsCount: 4,
                position: currentPage.toDouble(),
                decorator: DotsDecorator(
                  size: const Size.square(9.0),
                  activeSize: const Size(18.0, 9.0),
                  color: Color(0xffE3E9ED),
                  activeColor: AppColors.PrimaryColor,
                  activeShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
              ),
              HeightSpace(height: 24),
              Expanded(
                child: GridView(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16.w,
                    mainAxisSpacing: 16.h,
                  ),
                  children: [
                    CustomGridviewWidget(
                      title: "Send Money",
                      discription: "Send money yabrinss ",
                      image: AppAssets.send,
                    ),
                    CustomGridviewWidget(
                      title: "Pay the Bill",
                      discription: "pay bill",
                      image: AppAssets.wallet,
                    ),
                    CustomGridviewWidget(
                      title: "Request",
                      discription: "Regeust to Join",
                      image: AppAssets.send,
                    ),
                    CustomGridviewWidget(
                      title: "Contact",
                      discription: "Contact Us",
                      image: AppAssets.contact,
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
