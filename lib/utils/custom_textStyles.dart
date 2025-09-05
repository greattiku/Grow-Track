import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// You will need to define your text theme using the modern properties.
// Note: It's best to define this in a separate file for clarity.
final appTextTheme = TextTheme(
  // Use `display` for large, short, and important text.
  displayLarge: GoogleFonts.montserrat(
    fontSize: 48,
    fontWeight: FontWeight.bold,
  ),
  displayMedium: GoogleFonts.montserrat(
    fontSize: 42,
    fontWeight: FontWeight.bold,
  ),
  displaySmall: GoogleFonts.montserrat(
    fontSize: 34,
    fontWeight: FontWeight.bold,
  ),

  // Use `headline` for smaller, shorter, and important text.
  headlineLarge: GoogleFonts.montserrat(
    fontSize: 28,
    fontWeight: FontWeight.bold,
  ),
  headlineMedium: GoogleFonts.montserrat(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  ),

  // Use `title` for titles of cards, dialogs, etc.
  titleLarge: GoogleFonts.montserrat(fontSize: 20, fontWeight: FontWeight.bold),
  titleMedium: GoogleFonts.montserrat(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  ),

  // Use `body` for the main body of text.
  bodyLarge: GoogleFonts.montserrat(
    fontSize: 16,
    fontWeight: FontWeight.normal,
  ),
  bodyMedium: GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  ),
  bodySmall: GoogleFonts.montserrat(
    fontSize: 12,
    fontWeight: FontWeight.normal,
  ),

  // Use `label` for text on components like buttons.
  labelLarge: GoogleFonts.montserrat(
    fontSize: 16,
    fontWeight: FontWeight.w600, // Semi-bold for buttons
  ),
  labelMedium: GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w600,
  ),
  labelSmall: GoogleFonts.montserrat(fontSize: 10, fontWeight: FontWeight.w600),
);
