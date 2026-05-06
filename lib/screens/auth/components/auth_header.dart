import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/theme/game_colors.dart';
import '../../../core/theme/game_text_styles.dart';

/// The animated header for the auth screen — rocket icon, title, and subtitle.
class AuthHeader extends StatelessWidget {
  final double animationValue;

  const AuthHeader({super.key, required this.animationValue});

  @override
  Widget build(BuildContext context) {
    final bob = sin(animationValue * pi * 2 * 0.3) * 6;

    return Column(
      children: [
        // Floating rocket icon
        Transform.translate(
          offset: Offset(0, bob),
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  GameColors.cyanGlow.withAlpha(80),
                  GameColors.cyanDark.withAlpha(40),
                  GameColors.backgroundDark.withAlpha(60),
                ],
              ),
            ),
            child: const Center(
              child: Icon(Icons.rocket_launch_rounded, size: 36, color: GameColors.cyanGlow),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Title
        Text(
          'ENIGMA SPACE',
          style: GameTextStyles.titleHuge.copyWith(fontSize: 28),
        ),
        const SizedBox(height: 6),
        Text(
          'Join the adventure',
          style: GameTextStyles.menuText.copyWith(
            fontSize: 13,
            color: GameColors.textDimmed,
            letterSpacing: 2,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
