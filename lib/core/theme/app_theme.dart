import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Tema centralizado de la aplicación
class AppTheme {
  AppTheme._(); // Constructor privado para prevenir instanciación

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: AppColors.primary,
      textTheme: GoogleFonts.interTextTheme(),
      useMaterial3: true,
    );
  }
}
