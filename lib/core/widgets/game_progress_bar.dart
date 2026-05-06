import 'package:flutter/material.dart';
import '../theme/game_colors.dart';
import '../theme/game_text_styles.dart';

/// Animated loading / progress bar with glow effect.
class GameProgressBar extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final String? label;
  final double width;
  final double height;

  const GameProgressBar({
    super.key,
    required this.progress,
    this.label,
    this.width = 200,
    this.height = 22,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(height / 2),
            color: GameColors.progressBg,
            border: Border.all(
              color: GameColors.cyanDark.withAlpha(80),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: GameColors.cyanGlow.withAlpha(20),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(height / 2),
            child: Stack(
              children: [
                // Fill
                AnimatedContainer(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                  width: width * progress.clamp(0.0, 1.0),
                  height: height,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(height / 2),
                    gradient: const LinearGradient(
                      colors: [
                        GameColors.orangeButton,
                        GameColors.goldBright,
                        GameColors.orangeButton,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: GameColors.goldBright.withAlpha(80),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                ),
                // Highlight strip
                Positioned(
                  top: 3,
                  left: 4,
                  child: Container(
                    width: (width * progress.clamp(0.0, 1.0) - 8)
                        .clamp(0.0, double.infinity),
                    height: 4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: GameColors.goldShine.withAlpha(100),
                    ),
                  ),
                ),
                // Label
                if (label != null)
                  Center(
                    child: Text(label!, style: GameTextStyles.progressText),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
