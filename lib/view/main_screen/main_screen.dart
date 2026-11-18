import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';

import '../../constant/colors.dart';
import '../home/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> pages = [
    HomeScreen(),
    const Center(child: Text('Booking')),
    const Center(child: Text('Show message')),
    const Center(child: Text('Profile Page')),
    const Center(child: Text('Search Page')),
  ];

  final List<IconData> iconList = [
    Icons.home,
    Icons.wallet,
    Icons.message,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            currentIndex = 4;
          });
        },
        shape: const CircleBorder(),
        backgroundColor: currentIndex == 4
            ? Colors.black
            : AppColors.primaryColor.withValues(alpha: 0.6),

        foregroundColor: currentIndex == 4
            ? Colors.white
            : Colors.black,

        child: const Icon(Icons.search, color: Colors.white),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: AnimatedBottomNavigationBar(
        backgroundColor: AppColors.primaryColor.withValues(alpha: 0.6),
        icons: iconList,
        activeColor: Colors.black,
        inactiveColor: Colors.white,
        activeIndex: currentIndex,
        gapLocation: GapLocation.center,

        // notchSmoothness: NotchSmoothness.verySmoothEdge,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
