import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verse_ds/design/tokens/palette.dart';

class VerseTheme {
  
  static ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    
    primary: PaletteVerse.primary,
    onPrimary: PaletteVerse.onPrimary,
    secondary: PaletteVerse.secondary,
    onSecondary: PaletteVerse.onSecondary,
    

    surface: PaletteVerse.surface,
    onSurface: PaletteVerse.onSurface,
    
    error: PaletteVerse.error,
    onError: PaletteVerse.onError,
  );
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: lightColorScheme,
    );
  }

  static ThemeData get demoTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: lightColorScheme,
      textTheme: GoogleFonts.oswaldTextTheme(),
    );
  }
}
