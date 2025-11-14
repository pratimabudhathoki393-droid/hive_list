import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextTheme {
  static final TextStyle headingLarge = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static final TextStyle headingMedium = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );

  static final TextStyle subtitle = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );

  static final TextStyle body = GoogleFonts.poppins(
    fontSize: 14,
    color: Colors.black87,
  );

  static final TextStyle caption = GoogleFonts.poppins(
      fontSize: 10,
      color: const Color.fromARGB(255, 88, 87, 87),
      fontStyle: FontStyle.italic);

  static final TextStyle appBarGreeting = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );

  static final TextStyle appBarMessage = GoogleFonts.poppins(
    fontSize: 14,
    color: Colors.white70,
  );

  static final TextStyle smallText = GoogleFonts.poppins(
    fontSize: 12,
    color: Colors.white70,
  );
}
