
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class SmallText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;

  const SmallText({
    super.key,
    required this.text,
    required this.fontSize,
    required this.color, required FontWeight fontWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.poppins(
        fontSize: fontSize,
        color: color,
      ),
    );
  }
}

class MediumText extends StatelessWidget {
  final String text;
  final FontWeight fontWeight;
  final double fontSize;
  final double letterSpacing;
  final TextAlign textAlign;

  const MediumText({
    super.key,
    required this.text,
    required this.fontWeight,
    required this.fontSize,
    required this.letterSpacing,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: GoogleFonts.poppins(
        fontWeight: fontWeight,
        fontSize: fontSize,
        letterSpacing: letterSpacing,
      ),
    );
  }
}

class DescriptionText extends StatelessWidget {
  final String text;
  final double fontSize;
  final double letterSpacing;
  final TextAlign textAlign;

  const DescriptionText({
    super.key,
    required this.text,
    required this.fontSize,
    required this.letterSpacing,
    required this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: GoogleFonts.poppins(
        fontSize: fontSize,
        color: const Color(0xFF6B7280),
        letterSpacing: letterSpacing,//-0.48
      ),
    );
  }
}