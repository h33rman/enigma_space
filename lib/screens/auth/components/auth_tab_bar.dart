import 'package:flutter/material.dart';
import '../../../core/theme/game_colors.dart';
import '../../../core/theme/game_text_styles.dart';

/// Animated tab bar toggle between Sign In and Sign Up.
class AuthTabBar extends StatelessWidget {
  final bool isSignUp;
  final ValueChanged<bool> onToggle;

  const AuthTabBar({
    super.key,
    required this.isSignUp,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: GameColors.backgroundDark.withAlpha(180),
        border: Border.all(color: GameColors.panelBorder.withAlpha(30)),
      ),
      child: Row(
        children: [
          _buildTab('SIGN IN', !isSignUp, () => onToggle(false)),
          _buildTab('SIGN UP', isSignUp, () => onToggle(true)),
        ],
      ),
    );
  }

  Widget _buildTab(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            gradient: active
                ? const LinearGradient(
                    colors: [GameColors.cyanDark, GameColors.cyanGlow],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: GameTextStyles.menuText.copyWith(
                fontSize: 13,
                color: active ? GameColors.textWhite : GameColors.textDimmed,
                letterSpacing: 2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
