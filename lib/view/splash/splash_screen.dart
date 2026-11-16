
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_24/view/onboarding/onboarding1.dart';

import '../../constant/images.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    goToNextScreen();
  }

  void goToNextScreen() {
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;

      Get.to(()=>Onboarding1());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          AppImages.splashLogo,
          width: 200,
          height: 200,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
