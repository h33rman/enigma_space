import 'dart:math';
import 'package:flutter/material.dart';
import '../core/painters/space_background_painter.dart';
import '../core/painters/planets_painter.dart';
import '../core/theme/game_colors.dart';
import '../core/theme/game_text_styles.dart';
import '../core/widgets/golden_button.dart';
import '../core/widgets/game_progress_bar.dart';

/// The title / home screen of the Space Adventure game.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
  final _starField = StarField.generate(starCount: 80);

  late AnimationController _bgAnimController;
  late AnimationController _fadeInController;
  late AnimationController _progressController;

  late Animation<double> _titleSlide;
  late Animation<double> _subtitleSlide;
  late Animation<double> _buttonFade;
  late Animation<double> _progressFade;

  @override
  void initState() {
    super.initState();

    // Background star twinkling + title bounce — single continuous loop
    _bgAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    // Entrance fade-in sequence
    _fadeInController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    _titleSlide = CurvedAnimation(
      parent: _fadeInController,
      curve: const Interval(0.0, 0.4, curve: Curves.easeOutCubic),
    );
    _subtitleSlide = CurvedAnimation(
      parent: _fadeInController,
      curve: const Interval(0.2, 0.6, curve: Curves.easeOutCubic),
    );
    _buttonFade = CurvedAnimation(
      parent: _fadeInController,
      curve: const Interval(0.5, 0.8, curve: Curves.easeOut),
    );
    _progressFade = CurvedAnimation(
      parent: _fadeInController,
      curve: const Interval(0.7, 1.0, curve: Curves.easeOut),
    );

    // Progress bar animation
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    // Start entrance with mounted checks
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _fadeInController.forward();
    });
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) _progressController.forward();
    });
  }

  @override
  void dispose() {
    _bgAnimController.dispose();
    _fadeInController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // === Starfield (isolated repaint boundary) ===
          Positioned.fill(
            child: RepaintBoundary(
              child: AnimatedBuilder(
                animation: _bgAnimController,
                builder: (_, _) => CustomPaint(
                  painter: SpaceBackgroundPainter(
                    animationValue: _bgAnimController.value,
                    starField: _starField,
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),

          // === Planets (isolated repaint boundary) ===
          Positioned.fill(
            child: RepaintBoundary(
              child: AnimatedBuilder(
                animation: _bgAnimController,
                builder: (_, _) => CustomPaint(
                  painter: PlanetsPainter(animationValue: _bgAnimController.value),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),

          // === Main Content ===
          SafeArea(
            child: AnimatedBuilder(
              animation: Listenable.merge([_fadeInController, _bgAnimController, _progressController]),
              builder: (context, _) {
                // Title bounce derived from bgAnimController (no extra controller)
                final titleBounce = sin(_bgAnimController.value * pi * 2 / 3) * -6;

                return Center(
                  child: Column(
                    children: [
                      const Spacer(flex: 3),

                      // --- Title ---
                      Transform.translate(
                        offset: Offset(0, (1 - _titleSlide.value) * -60 + titleBounce),
                        child: Opacity(
                          opacity: _titleSlide.value.clamp(0.0, 1.0),
                          child: Column(
                            children: [
                              _buildSparkles(),
                              const SizedBox(height: 8),
                              Text('SPACE', style: GameTextStyles.titleHuge),
                              const SizedBox(height: 2),
                              Transform.translate(
                                offset: Offset(0, (1 - _subtitleSlide.value) * 30),
                                child: Opacity(
                                  opacity: _subtitleSlide.value.clamp(0.0, 1.0),
                                  child: Text('ADVENTURE', style: GameTextStyles.titleSub),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const Spacer(flex: 2),

                      // --- START Button ---
                      Transform.scale(
                        scale: 0.5 + _buttonFade.value * 0.5,
                        child: Opacity(
                          opacity: _buttonFade.value.clamp(0.0, 1.0),
                          child: GoldenButton(
                            text: 'START',
                            width: 240,
                            height: 64,
                            onPressed: _showStartEffect,
                          ),
                        ),
                      ),

                      const Spacer(flex: 3),

                      // --- Progress Bar ---
                      Opacity(
                        opacity: _progressFade.value.clamp(0.0, 1.0),
                        child: Transform.translate(
                          offset: Offset(0, (1 - _progressFade.value) * 30),
                          child: GameProgressBar(
                            progress: _progressController.value * 0.65,
                            label: '${(_progressController.value * 65).toInt()}%',
                            width: 200,
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSparkles() {
    return SizedBox(
      width: 120,
      height: 20,
      child: CustomPaint(
        painter: _SparklesPainter(animationValue: _bgAnimController.value),
      ),
    );
  }

  void _showStartEffect() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🚀 Launching adventure...', style: GameTextStyles.menuText.copyWith(fontSize: 14)),
        backgroundColor: GameColors.backgroundMid,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

/// Small sparkle particles around the title.
class _SparklesPainter extends CustomPainter {
  final double animationValue;
  _SparklesPainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(42);
    final paint = Paint();

    for (int i = 0; i < 6; i++) {
      final baseX = random.nextDouble() * size.width;
      final baseY = random.nextDouble() * size.height;
      final phase = random.nextDouble();
      final sparkle = (sin((animationValue + phase) * pi * 2 * 1.5) + 1) / 2;

      paint.color = GameColors.goldBright.withAlpha((sparkle * 200).toInt());
      final starSize = 1.5 + sparkle * 2;
      _drawMiniStar(canvas, Offset(baseX, baseY), starSize, paint);
    }
  }

  void _drawMiniStar(Canvas canvas, Offset center, double s, Paint paint) {
    canvas.drawPath(
      Path()
        ..moveTo(center.dx, center.dy - s)
        ..lineTo(center.dx + s * 0.3, center.dy)
        ..lineTo(center.dx + s, center.dy)
        ..lineTo(center.dx + s * 0.4, center.dy + s * 0.4)
        ..lineTo(center.dx + s * 0.6, center.dy + s)
        ..lineTo(center.dx, center.dy + s * 0.6)
        ..lineTo(center.dx - s * 0.6, center.dy + s)
        ..lineTo(center.dx - s * 0.4, center.dy + s * 0.4)
        ..lineTo(center.dx - s, center.dy)
        ..lineTo(center.dx - s * 0.3, center.dy)
        ..close(),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _SparklesPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
