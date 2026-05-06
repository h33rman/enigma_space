import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/game_colors.dart';

/// A glassmorphic panel with frosted blur, border glow, and subtle gradient.
/// Used for overlays, forms, and modal panels throughout the game UI.
class GlassPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color borderColor;
  final double blurAmount;

  const GlassPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius = 24,
    this.borderColor = GameColors.panelBorder,
    this.blurAmount = 12,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurAmount, sigmaY: blurAmount),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                GameColors.panelBlue.withAlpha(140),
                GameColors.panelBlueDark.withAlpha(120),
                GameColors.backgroundDark.withAlpha(100),
              ],
            ),
            border: Border.all(
              color: borderColor.withAlpha(60),
              width: 1.5,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
