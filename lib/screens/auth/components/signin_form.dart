import 'package:flutter/material.dart';
import '../../../core/theme/game_colors.dart';
import '../../../core/theme/game_text_styles.dart';
import '../../../core/widgets/space_text_field.dart';
import '../../../core/widgets/golden_button.dart';

/// The sign-in form with email, password fields and action button.
class SignInForm extends StatefulWidget {
  final VoidCallback? onSignIn;
  final VoidCallback? onForgotPassword;

  const SignInForm({super.key, this.onSignIn, this.onForgotPassword});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Email
        SpaceTextField(
          hintText: 'Email address',
          prefixIcon: Icons.email_outlined,
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 14),

        // Password
        SpaceTextField(
          hintText: 'Password',
          prefixIcon: Icons.lock_outline_rounded,
          controller: _passwordCtrl,
          obscureText: _obscurePassword,
          suffixIcon: GestureDetector(
            onTap: () => setState(() => _obscurePassword = !_obscurePassword),
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Icon(
                _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                color: GameColors.textDimmed,
                size: 20,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Forgot password
        Align(
          alignment: Alignment.centerRight,
          child: GestureDetector(
            onTap: widget.onForgotPassword,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                'Forgot password?',
                style: GameTextStyles.labelSmall.copyWith(
                  color: GameColors.cyanLight,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Sign In button
        Center(
          child: GoldenButton(
            text: 'SIGN IN',
            width: 200,
            height: 52,
            onPressed: widget.onSignIn,
          ),
        ),
      ],
    );
  }
}
