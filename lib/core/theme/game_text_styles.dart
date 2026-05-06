import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'game_colors.dart';

/// Typography styles for the Space Adventure game.
class GameTextStyles {
  GameTextStyles._();

  /// Giant title — "SPACE" text
  static TextStyle get titleHuge => GoogleFonts.bungee(
    fontSize: 52,
    fontWeight: FontWeight.w900,
    color: GameColors.textWhite,
    letterSpacing: 4,
    shadows: [
      const Shadow(
        color: Color(0xFF000066),
        offset: Offset(3, 3),
        blurRadius: 0,
      ),
      Shadow(
        color: GameColors.cyanGlow.withAlpha(120),
        offset: const Offset(0, 0),
        blurRadius: 20,
      ),
    ],
  );

  /// Subtitle — "ADVENTURE" text
  static TextStyle get titleSub => GoogleFonts.bungee(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: GameColors.goldBright,
    letterSpacing: 8,
    shadows: [
      const Shadow(
        color: Color(0xFF000066),
        offset: Offset(2, 2),
        blurRadius: 0,
      ),
      Shadow(
        color: GameColors.goldBright.withAlpha(80),
        offset: const Offset(0, 0),
        blurRadius: 15,
      ),
    ],
  );

  /// Button text
  static TextStyle get buttonText => GoogleFonts.bungee(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: GameColors.textWhite,
    letterSpacing: 3,
    shadows: [
      const Shadow(
        color: Color(0x88000000),
        offset: Offset(1, 2),
        blurRadius: 2,
      ),
    ],
  );

  /// HUD / score text
  static TextStyle get hudText => GoogleFonts.pressStart2p(
    fontSize: 14,
    color: GameColors.textWhite,
  );

  /// Menu item text
  static TextStyle get menuText => GoogleFonts.bungee(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: GameColors.textWhite,
    letterSpacing: 2,
  );

  /// Small label
  static TextStyle get labelSmall => GoogleFonts.outfit(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: GameColors.textDimmed,
  );

  /// Progress label
  static TextStyle get progressText => GoogleFonts.outfit(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: GameColors.textWhite,
  );
}
