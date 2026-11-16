import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constant/images.dart';
import '../../constant/text.dart';
import '../widget/Custom_button.dart';
import '../widget/custom_outline_button.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white,
              Color(0xFF4CAF50),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 20,
              children: [
                SizedBox(height: 150,),
                Image.asset(AppImages.splashLogo,height: 200, width: 200),
                MediumText(text: 'Welcome to Service 24',fontWeight: FontWeight.bold,fontSize: 30,letterSpacing:0),
                CustomButton(text: 'LOG IN', onTap: () {  },),
                CustomOutlineButton(text: 'SIGN UP', onTap: () {  },)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
