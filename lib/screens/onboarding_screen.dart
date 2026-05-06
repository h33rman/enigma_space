import 'dart:math';
import 'package:flutter/material.dart';
import '../core/painters/space_background_painter.dart';
import '../core/theme/game_colors.dart';
import '../core/theme/game_text_styles.dart';
import '../core/widgets/golden_button.dart';
import 'auth/auth_screen.dart';

/// 3-page onboarding with space-themed illustrations and smooth transitions.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  final _starField = StarField.generate(starCount: 50);
  late PageController _pageCtrl;
  late AnimationController _animCtrl; // Single controller for bg + float
  int _currentPage = 0;

  static const _pages = [
    _OnboardingData(
      icon: Icons.explore_rounded,
      title: 'EXPLORE THE\nGALAXY',
      description: 'Travel through mysterious star systems,\ndiscover alien worlds, and chart\nunknown territories.',
      accentColor: GameColors.cyanGlow,
      secondaryColor: GameColors.cyanDark,
    ),
    _OnboardingData(
      icon: Icons.diamond_rounded,
      title: 'COLLECT\nTREASURES',
      description: 'Gather cosmic gems, golden coins,\nand rare artifacts scattered across\nthe universe.',
      accentColor: GameColors.goldBright,
      secondaryColor: GameColors.orangeButton,
    ),
    _OnboardingData(
      icon: Icons.shield_rounded,
      title: 'CONQUER\nCHALLENGES',
      description: 'Battle space pirates, dodge asteroid\nfields, and prove yourself as the\nultimate space explorer.',
      accentColor: GameColors.planetGreen,
      secondaryColor: GameColors.cyanDark,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageCtrl = PageController();
    // Single animation controller drives both starfield twinkle and floating bob
    _animCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat();
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  void _goToHome() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => const AuthScreen(),
        transitionsBuilder: (_, a, _, c) => FadeTransition(opacity: a, child: c),
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageCtrl.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    } else {
      _goToHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    final sz = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(children: [
        // Starfield (isolated repaint boundary)
        Positioned.fill(child: RepaintBoundary(
          child: AnimatedBuilder(
            animation: _animCtrl,
            builder: (_, _) => CustomPaint(
              painter: SpaceBackgroundPainter(animationValue: _animCtrl.value, starField: _starField),
              child: const SizedBox.expand(),
            ),
          ),
        )),

        // Pages
        PageView.builder(
          controller: _pageCtrl,
          itemCount: _pages.length,
          onPageChanged: (i) => setState(() => _currentPage = i),
          itemBuilder: (ctx, i) => AnimatedBuilder(
            animation: _animCtrl,
            builder: (_, _) => _buildPage(_pages[i], sz),
          ),
        ),

        // Skip button
        Positioned(top: 50, right: 24, child: _currentPage < _pages.length - 1
          ? GestureDetector(
              onTap: _goToHome,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white.withAlpha(15),
                  border: Border.all(color: Colors.white.withAlpha(30)),
                ),
                child: Text('SKIP', style: GameTextStyles.menuText.copyWith(fontSize: 13, color: GameColors.textDimmed)),
              ),
            )
          : const SizedBox.shrink()),

        // Bottom: dots + button
        Positioned(bottom: 50, left: 0, right: 0, child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(_pages.length, (i) {
              final active = i == _currentPage;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 5),
                width: active ? 28 : 10,
                height: 10,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: active ? _pages[_currentPage].accentColor : GameColors.textDimmed.withAlpha(80),
                ),
              );
            })),
            const SizedBox(height: 32),
            GoldenButton(
              text: _currentPage < _pages.length - 1 ? 'NEXT' : 'START',
              width: 200,
              height: 56,
              onPressed: _nextPage,
            ),
          ],
        )),
      ]),
    );
  }

  Widget _buildPage(_OnboardingData data, Size sz) {
    // Use sin for floating bob — derived from same controller
    final bobY = sin(_animCtrl.value * pi * 2 * 0.5) * 8;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(children: [
        SizedBox(height: sz.height * 0.15),
        Transform.translate(
          offset: Offset(0, bobY),
          child: _buildIllustration(data, sz),
        ),
        SizedBox(height: sz.height * 0.06),
        Text(data.title, textAlign: TextAlign.center,
          style: GameTextStyles.titleHuge.copyWith(
            fontSize: 32, height: 1.2,
            shadows: [
              Shadow(color: data.accentColor.withAlpha(80), blurRadius: 20),
              const Shadow(color: Color(0xFF000044), offset: Offset(2, 2)),
            ],
          )),
        const SizedBox(height: 20),
        Text(data.description, textAlign: TextAlign.center,
          style: GameTextStyles.menuText.copyWith(
            fontSize: 14, fontWeight: FontWeight.w400,
            color: GameColors.textDimmed, letterSpacing: 0.5, height: 1.6,
          )),
      ]),
    );
  }

  Widget _buildIllustration(_OnboardingData data, Size sz) {
    final ilSize = sz.width * 0.45;

    return SizedBox(
      width: ilSize, height: ilSize,
      child: Stack(alignment: Alignment.center, children: [
        // Outer ring
        DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: data.accentColor.withAlpha(30), width: 2),
          ),
          child: SizedBox(width: ilSize, height: ilSize),
        ),
        // Mid ring
        DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: data.accentColor.withAlpha(20), width: 1),
          ),
          child: SizedBox(width: ilSize * 0.75, height: ilSize * 0.75),
        ),
        // Orbiting dots (use single controller)
        ...List.generate(4, (i) {
          final angle = (_animCtrl.value * pi * 2) + (i * pi / 2);
          final orbitR = ilSize * 0.38;
          return Positioned(
            left: ilSize / 2 + cos(angle) * orbitR - 4,
            top: ilSize / 2 + sin(angle) * orbitR - 4,
            child: SizedBox(width: 8, height: 8,
              child: DecoratedBox(decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: data.accentColor.withAlpha(150),
              ))),
          );
        }),
        // Center icon
        Container(
          width: ilSize * 0.45, height: ilSize * 0.45,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(colors: [
              data.accentColor.withAlpha(60),
              data.secondaryColor.withAlpha(30),
              GameColors.backgroundDark.withAlpha(80),
            ]),
          ),
          child: Icon(data.icon, size: ilSize * 0.18, color: data.accentColor),
        ),
      ]),
    );
  }
}

class _OnboardingData {
  final IconData icon;
  final String title;
  final String description;
  final Color accentColor;
  final Color secondaryColor;

  const _OnboardingData({
    required this.icon,
    required this.title,
    required this.description,
    required this.accentColor,
    required this.secondaryColor,
  });
}
