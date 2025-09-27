import 'package:finance/core/theming&styling/app_colors.dart';
import 'package:finance/features/MyCardsScreen/my_cards.dart';
import 'package:finance/features/add_button/add_button.dart';
import 'package:finance/features/homeScreen/home_screen.dart';
import 'package:finance/features/profile/profile_screen.dart';
import 'package:finance/features/staticticScreen/statictic_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Widget> Screens = [
    HomeScreen(),
    MyCards(),
    AddButton(),
    StaticticScreen(),
    ProfileScreen(),
  ];
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        iconSize: 21.sp,
        unselectedItemColor: AppColors.greyColor,
        selectedItemColor: AppColors.PrimaryColor,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.wallet), label: 'My card'),

          BottomNavigationBarItem(
            icon: Container(
              decoration: BoxDecoration(
                color: AppColors.PrimaryColor,
                shape: BoxShape.circle,
              ),
              height: 48.w,
              width: 48.w,
              child: Icon(Icons.add, size: 24.sp, color: Colors.white),
            ),
            label: 'Add',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insert_chart_outlined_rounded),
            label: 'Statistic',
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
