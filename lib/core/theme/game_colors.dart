import 'package:flutter/material.dart';

/// Core color palette for the Space Adventure game UI.
class GameColors {
  GameColors._();

  // === Background Gradient ===
  static const Color backgroundDark = Color(0xFF0A0A2E);
  static const Color backgroundMid = Color(0xFF1A1055);
  static const Color backgroundLight = Color(0xFF2D1B69);
  static const Color backgroundAccent = Color(0xFF3D1F7A);

  // === Gold / Button Colors ===
  static const Color goldBright = Color(0xFFFFD700);
  static const Color goldDark = Color(0xFFE5A100);
  static const Color goldDeep = Color(0xFFCC8400);
  static const Color goldShadow = Color(0xFF8B5E00);
  static const Color goldShine = Color(0xFFFFF3B0);
  static const Color orangeButton = Color(0xFFFF8C00);
  static const Color orangeButtonDark = Color(0xFFCC6600);

  // === Cyan / Ice Panel ===
  static const Color cyanLight = Color(0xFF7DD3FC);
  static const Color cyanMid = Color(0xFF38BDF8);
  static const Color cyanDark = Color(0xFF0284C7);
  static const Color cyanGlow = Color(0xFF67E8F9);
  static const Color panelBlue = Color(0xFF1E3A5F);
  static const Color panelBlueDark = Color(0xFF0F2240);
  static const Color panelBorder = Color(0xFF5CB8E4);

  // === Stars & Accents ===
  static const Color starYellow = Color(0xFFFFD700);
  static const Color starOrange = Color(0xFFFF9500);
  static const Color starEmpty = Color(0xFF4A4A6A);

  // === Planet Colors ===
  static const Color planetPurple = Color(0xFF6B4B8A);
  static const Color planetBlue = Color(0xFF3B7DD8);
  static const Color planetBrown = Color(0xFF8B6F47);
  static const Color planetGreen = Color(0xFF2ECC71);

  // === Text ===
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGold = Color(0xFFFFD700);
  static const Color textCyan = Color(0xFF7DD3FC);
  static const Color textDimmed = Color(0xFF8888AA);

  // === Progress Bar ===
  static const Color progressBg = Color(0xFF1A1A4A);
  static const Color progressFill = Color(0xFFFF9500);
  static const Color progressGlow = Color(0xFFFFD700);

  // === Gradients ===
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [backgroundAccent, backgroundMid, backgroundDark],
    stops: [0.0, 0.4, 1.0],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [goldShine, goldBright, goldDark, goldDeep],
    stops: [0.0, 0.3, 0.7, 1.0],
  );

  static const LinearGradient orangeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [goldBright, orangeButton, orangeButtonDark],
  );

  static const LinearGradient panelGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x88389BDE),
      Color(0x662B6CB3),
      Color(0x441E4D8C),
    ],
  );
}
