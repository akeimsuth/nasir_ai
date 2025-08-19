import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: Colors.purple,
      secondary: Colors.orange,
      background: Colors.grey[100]!,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: Colors.purple,
      secondary: Colors.orange,
      background: const Color(0xFF1E1E1E),
      surface: const Color(0xFF2C2C2C),
    ),
    scaffoldBackgroundColor: const Color(0xFF1E1E1E),
    cardColor: const Color(0xFF2C2C2C),
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
  );
}
