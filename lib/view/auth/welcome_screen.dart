import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constant/images.dart';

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
          child: Column(
            children: [
              Image.asset(AppImages.splashLogo,height: 200, width: 200),
              Text('Service 24',style: GoogleFonts.poppins(
                color: Colors.black
              ))
            ],
          ),
        ),
      ),
    );
  }
}
