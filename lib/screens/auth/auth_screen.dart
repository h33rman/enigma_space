import 'package:flutter/material.dart';
import '../../core/painters/space_background_painter.dart';
import '../../core/widgets/glass_panel.dart';
import 'components/auth_header.dart';
import 'components/auth_tab_bar.dart';
import 'components/signin_form.dart';
import 'components/signup_form.dart';
import 'components/social_login_row.dart';

/// Auth screen with animated toggle between Sign In and Sign Up.
/// Composed of modular components: header, tab bar, forms, and social login.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen>
    with SingleTickerProviderStateMixin {
  final _starField = StarField.generate(starCount: 50);
  late AnimationController _animCtrl;
  bool _isSignUp = false;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          // === Animated Starfield ===
          Positioned.fill(
            child: RepaintBoundary(
              child: AnimatedBuilder(
                animation: _animCtrl,
                builder: (_, _) => CustomPaint(
                  painter: SpaceBackgroundPainter(
                    animationValue: _animCtrl.value,
                    starField: _starField,
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),

          // === Scrollable Content ===
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height -
                      MediaQuery.of(context).padding.top -
                      MediaQuery.of(context).padding.bottom,
                ),
                child: AnimatedBuilder(
                  animation: _animCtrl,
                  builder: (_, _) => Column(
                    children: [
                      SizedBox(height: MediaQuery.of(context).size.height * 0.06),

                      // --- Header ---
                      AuthHeader(animationValue: _animCtrl.value),

                      const SizedBox(height: 28),

                      // --- Glass Panel with form ---
                      GlassPanel(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            // Tab bar
                            AuthTabBar(
                              isSignUp: _isSignUp,
                              onToggle: (v) => setState(() => _isSignUp = v),
                            ),
                            const SizedBox(height: 24),

                            // Form (animated switch)
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 350),
                              switchInCurve: Curves.easeOut,
                              switchOutCurve: Curves.easeIn,
                              transitionBuilder: (child, animation) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: SlideTransition(
                                    position: Tween<Offset>(
                                      begin: const Offset(0.05, 0),
                                      end: Offset.zero,
                                    ).animate(animation),
                                    child: child,
                                  ),
                                );
                              },
                              child: _isSignUp
                                  ? SignUpForm(
                                      key: const ValueKey('signup'),
                                      onSignUp: _handleSignUp,
                                    )
                                  : SignInForm(
                                      key: const ValueKey('signin'),
                                      onSignIn: _handleSignIn,
                                      onForgotPassword: _handleForgotPassword,
                                    ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // --- Social Login ---
                      const SocialLoginRow(),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleSignIn() {
    // TODO: Implement sign in logic
    debugPrint('Sign in tapped');
  }

  void _handleSignUp() {
    // TODO: Implement sign up logic
    debugPrint('Sign up tapped');
  }

  void _handleForgotPassword() {
    // TODO: Implement forgot password
    debugPrint('Forgot password tapped');
  }
}
