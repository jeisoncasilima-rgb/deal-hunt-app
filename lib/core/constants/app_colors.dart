import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  //Colores primarios

  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF4B44CC);
  static const Color primaryLigth = Color(0xFF9D97FF);

  //ACCENT

  static const Color accent = Color(0xFFFF6B35);
  static const Color accentLigth = Color(0xFFFF9A6C);

  static const Color backgroudLigth = Color(0xFFF8F9FE);
  static const Color backgroudDark = Color(0xFF121212);
  static const Color surfaceLigth = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E2E);
  static const Color cardDark = Color(0xFF252535);

  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textLigth = Color(0xFFFFFFFF);
  static const Color textDarkSecondary = Color(0xFFB0B0C0);

  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color expired = Color(0xFF9CA3AF);

  static const Color catFood = Color(0xFFFF6B6B);
  static const Color catTech = Color(0xFF4ECDC4);
  static const Color catFashion = Color(0xFFFF8ED4);
  static const Color catTravel = Color(0xFF45B7D1);
  static const Color catSport = Color(0xFF96CEB4);
  static const Color catEnterteinmet = Color(0xFFFFBE0B);
  static const Color catHealth = Color(0xFF06D6A0);
  static const Color catAll = Color(0xFF6C63FF);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C63FF), Color(0xFF9D97FF)],
  );

  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1A2E), Color(0xFF252535)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF6B35), Color(0xFFFFBE0B)],
  );
}
