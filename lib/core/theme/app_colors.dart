import 'package:flutter/material.dart';

/// Paleta de colores centralizada de la aplicación
class AppColors {
  AppColors._(); // Constructor privado para prevenir instanciación

  // Azules (brand colors)
  static const primary = Color(0xff1565c0);
  static const primaryLight = Color(0xff3665c0);
  static const chipBackground = Color(0xffe3f2fd);
  static const chipBorder = Color(0xffBADEFB);
  static const subtitle = Color(0xffb9cae1);

  // Verdes (tags de prioridad/éxito)
  static const successDark = Color(0xff27500a);
  static const successBackground = Color(0xffEAF3DE);
  static const successBorder = Color(0xffc0dd97);

  // Textos
  static const textPrimary = Color(0xff1a2033);
  static const textSecondary = Color(0xff6b7a99);

  // Fondos y bordes de cards
  static const cardBackground = Color(0xfff7f9ff);
  static const cardBorder = Color(0xffeef2f8);


  // Auth / Sign in & Sign up
static const authGradientStart = Color(0xffB82A52);
static const authGradientMid1  = Color(0xff911C3A);
static const authGradientMid2  = Color(0xff5E1A38);
static const authGradientEnd   = Color(0xff2C1736);

static const authGradientColors = [
  authGradientStart,
  authGradientMid1,
  authGradientMid2,
  authGradientEnd,
];


}
