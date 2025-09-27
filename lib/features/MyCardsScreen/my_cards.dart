import 'package:carousel_slider/carousel_slider.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:finance/features/MyCardsScreen/widgets/cards_carousel.dart';
import 'package:finance/features/MyCardsScreen/widgets/head_row_cards.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyCards extends StatefulWidget {
  const MyCards({super.key});

  @override
  State<MyCards> createState() => _MyCardsState();
}

class _MyCardsState extends State<MyCards> {
  @override
  Widget build(BuildContext context) {
    int currentPage = 0;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(24.sp),
          child: Column(
            children: [
              const HeadRowCards(),
              const HeightSpace(height: 24),
              Expanded(
                child: CarouselSlider(
                  options: CarouselOptions(
                    scrollDirection: Axis.vertical,
                    height: 179.h,
                    viewportFraction: .4.h,
                    padEnds: false,
                    enlargeCenterPage: true,
                    initialPage: currentPage,
                    onPageChanged: (index, reason) {
                      setState(() {
                        currentPage = index;
                      });
                    },
                  ),
                  items: [
                    CardsCarousel(
                      nameCard: "CIB",
                      money: 25000,
                      numberCard: "12345678987654",
                      date: "25/6",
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
