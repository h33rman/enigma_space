import 'package:flutter/material.dart';
import '../../../core/theme/game_colors.dart';
import '../../../core/theme/game_text_styles.dart';

/// Social login buttons row (Google, Apple, etc.)
class SocialLoginRow extends StatelessWidget {
  final VoidCallback? onGoogle;
  final VoidCallback? onApple;
  final VoidCallback? onFacebook;

  const SocialLoginRow({
    super.key,
    this.onGoogle,
    this.onApple,
    this.onFacebook,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Divider with "or"
        Row(
          children: [
            Expanded(child: Divider(color: GameColors.textDimmed.withAlpha(50), thickness: 1)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'OR',
                style: GameTextStyles.labelSmall.copyWith(
                  color: GameColors.textDimmed.withAlpha(150),
                  letterSpacing: 2,
                ),
              ),
            ),
            Expanded(child: Divider(color: GameColors.textDimmed.withAlpha(50), thickness: 1)),
          ],
        ),
        const SizedBox(height: 20),

        // Social buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SocialButton(
              icon: Icons.g_mobiledata_rounded,
              label: 'Google',
              onTap: onGoogle,
            ),
            const SizedBox(width: 16),
            _SocialButton(
              icon: Icons.apple_rounded,
              label: 'Apple',
              onTap: onApple,
            ),
            const SizedBox(width: 16),
            _SocialButton(
              icon: Icons.facebook_rounded,
              label: 'Facebook',
              onTap: onFacebook,
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _SocialButton({
    required this.icon,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 64,
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: GameColors.backgroundDark.withAlpha(180),
          border: Border.all(color: GameColors.panelBorder.withAlpha(40)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: GameColors.textDimmed, size: 22),
            const SizedBox(height: 2),
            Text(
              label,
              style: GameTextStyles.labelSmall.copyWith(fontSize: 8, color: GameColors.textDimmed.withAlpha(150)),
            ),
          ],
        ),
      ),
    );
  }
}
