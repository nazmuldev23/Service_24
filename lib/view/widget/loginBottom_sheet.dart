import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:service_24/view/main_screen/main_screen.dart';
import 'package:service_24/view/widget/Custom_button.dart';

import '../../constant/colors.dart';

class LoginBottomSheet extends StatelessWidget {
  LoginBottomSheet({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: SingleChildScrollView(
        child: Column(
          spacing: 10,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 5,
                width: 45,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF00C853),
                      Colors.black,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(32),
                ),
              ),
            ),

            // SizedBox(height: 25),

            Text(
              "Welcome Back!",
              style: GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            Text("Login to your account",style: GoogleFonts.poppins(color: AppColors.primaryColor)),
            Text("Email Address",style:GoogleFonts.poppins(fontWeight:FontWeight.w600)),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                hintText: "Enter your email",
                prefixIcon: const Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            Text("Password",style:GoogleFonts.poppins(fontWeight:FontWeight.w600)),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: "Enter your password",
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: const Icon(Icons.visibility_off),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child:  Text("Forgot Password?",style:GoogleFonts.poppins(color: AppColors.primaryColor)),
              ),
            ),

            CustomButton(text: 'LOG IN', onTap: () {
              Get.off(()=>MainScreen());
            }),

            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     Text("Don't have an account? ",style:GoogleFonts.poppins(color: Colors.redAccent)),
            //     TextButton(onPressed: () {}, child: Text("Sign Up",style:GoogleFonts.poppins(color: AppColors.primaryColor))),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
