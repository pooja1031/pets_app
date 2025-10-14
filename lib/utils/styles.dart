import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class AppStyles {
  static final TextStyle titleStyle = GoogleFonts.merriweather(
    fontSize: 24,
    color: Colors.white,
    fontWeight: FontWeight.w700,
    fontStyle: FontStyle.italic,
    shadows: [
      Shadow(
        offset: Offset(2.0, 2.0),
        blurRadius: 9.0,
        color: Colors.black.withOpacity(0.5),
      ),
    ],
  );

  static final TextStyle subTitleStyle = GoogleFonts.merriweather(
    fontSize: 24,
    color: AppColors.textBlack,
    fontWeight: FontWeight.w700,
    fontStyle: FontStyle.italic,
    shadows: [
      Shadow(
        offset: Offset(2.0, 2.0),
        blurRadius: 9.0,
        color: Colors.black.withOpacity(0.5),
      ),
    ],
  );

  static final ButtonStyle elevatedButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: AppColors.buttonColors,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.zero,
    ),
    shadowColor: Colors.black.withOpacity(0.5),
    elevation: 10,
  );
}
