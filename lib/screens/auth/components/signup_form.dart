import 'package:flutter/material.dart';
import '../../../core/theme/game_colors.dart';
import '../../../core/widgets/space_text_field.dart';
import '../../../core/widgets/golden_button.dart';

/// The sign-up form with username, email, password, and confirm password.
class SignUpForm extends StatefulWidget {
  final VoidCallback? onSignUp;

  const SignUpForm({super.key, this.onSignUp});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _usernameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Username
        SpaceTextField(
          hintText: 'Space name',
          prefixIcon: Icons.person_outline_rounded,
          controller: _usernameCtrl,
        ),
        const SizedBox(height: 14),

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
          suffixIcon: _buildToggle(
            obscure: _obscurePassword,
            onTap: () => setState(() => _obscurePassword = !_obscurePassword),
          ),
        ),
        const SizedBox(height: 14),

        // Confirm Password
        SpaceTextField(
          hintText: 'Confirm password',
          prefixIcon: Icons.lock_outline_rounded,
          controller: _confirmCtrl,
          obscureText: _obscureConfirm,
          suffixIcon: _buildToggle(
            obscure: _obscureConfirm,
            onTap: () => setState(() => _obscureConfirm = !_obscureConfirm),
          ),
        ),
        const SizedBox(height: 24),

        // Sign Up button
        Center(
          child: GoldenButton(
            text: 'SIGN UP',
            width: 200,
            height: 52,
            onPressed: widget.onSignUp,
          ),
        ),
      ],
    );
  }

  Widget _buildToggle({required bool obscure, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 12),
        child: Icon(
          obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: GameColors.textDimmed,
          size: 20,
        ),
      ),
    );
  }
}
