import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_24/constant/images.dart';
import 'package:service_24/constant/text.dart';
import 'package:service_24/view/onboarding/onboarding3.dart';
import '../../constant/string.dart';
import '../widget/indicator.dart';
import '../widget/onboarding_button.dart';

class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 10,
            children: [
              SizedBox(height: 100),
              Image.asset(AppImages.onboarding2, height: 200, width: 200),
              SizedBox(height: 20),
              MediumText(text: AppText.onboarding2Title, fontWeight: FontWeight.bold, fontSize: 23, letterSpacing: 0,textAlign: TextAlign.center,),
              SmallText(text: AppText.onboarding2Description, fontSize: 18, color: Colors.black45,fontWidth:FontWeight.bold),
              SizedBox(height: 60,),
              CustomPageIndicator(currentIndex: 1,),
              SizedBox(height: 100,),
              OnboardingButton(text: 'Next', onTap: () { Get.to(()=> Onboarding3());}),
            ],
          ),
        ),
      ),
    );
  }
}
