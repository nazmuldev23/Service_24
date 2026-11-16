import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_24/constant/images.dart';
import 'package:service_24/view/onboarding/onboarding2.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:service_24/view/widget/service_categoris.dart';
import '../widget/indicator.dart';
import '../widget/onboarding_button.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 100,),
              Image.asset(AppImages.onboarding1, height: 200, width: 200),
              SizedBox(height: 20,),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00C853), Colors.black],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  'আপনার এলাকার বিশ্বস্ত সেবা এখন\nএক ক্লিকে',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 20,
                children: [
                  CustomServiceItem(icon: Icons.speed, name: 'Fast\nService'),
                  CustomServiceItem(icon: Icons.verified_user_sharp, name: 'Trusted\nProvider'),
                  CustomServiceItem(icon: Icons.location_on_outlined, name: 'Location\nBased'),
                  CustomServiceItem(icon: Icons.headset_mic_rounded, name: '24/7\nSupport'),
                ],
              ),
              SizedBox(height: 60,),
              CustomPageIndicator(currentIndex: 0,),
              SizedBox(height: 100,),
              OnboardingButton(text: 'Get Start', onTap: () { Get.to(()=>Onboarding2()); },),

            ],
          ),
        ),
      ),
    );
  }
}
