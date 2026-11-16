import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_24/constant/images.dart';
import 'package:service_24/view/auth/welcome_screen.dart';
import '../../constant/string.dart';
import '../../constant/text.dart';
import '../widget/indicator.dart';
import '../widget/onboarding_button.dart';

class Onboarding3 extends StatelessWidget {
  const Onboarding3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 10,
            children: [
              SizedBox(height: 120),
              Image.asset(AppImages.onboarding3, height: 200, width: 200),
              MediumText(text: AppText.onboarding3Title, fontWeight: FontWeight.bold, fontSize: 23, letterSpacing: 0),
              SmallText(text: AppText.onboarding3Description, fontSize: 18, color: Colors.black45,fontWidth:FontWeight.bold),
              SizedBox(height: 60,),
              CustomPageIndicator(currentIndex: 2,),
              SizedBox(height: 100,),
              OnboardingButton(text: 'Next', onTap: () {
                Get.to(()=> WelcomeScreen());
              }),
            ],
          ),
        ),
      ),
    );
  }
}
