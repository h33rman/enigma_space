import 'dart:math';
import 'package:flutter/material.dart';
import '../core/painters/space_background_painter.dart';
import '../core/theme/game_colors.dart';
import '../core/theme/game_text_styles.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Pre-generate stars ONCE
  final _starField = StarField.generate(starCount: 60);

  late AnimationController _bgCtrl;
  late AnimationController _seqCtrl;
  late AnimationController _pulseCtrl;

  late Animation<double> _logoScale, _logoOp, _titleOp, _subOp, _fadeOut;
  late Animation<double> _rocketY, _rocketOp, _exhaustS, _ringExp;

  @override
  void initState() {
    super.initState();

    // Single bg controller for stars + rocket exhaust flicker
    _bgCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat();

    // Main sequence — drives logo, title, rocket, fade out
    _seqCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 4500));

    // Pulse glow
    _pulseCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))..repeat(reverse: true);

    // All derived animations from _seqCtrl (no extra controllers needed)
    _logoScale = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _seqCtrl, curve: const Interval(0.0, 0.3, curve: Curves.easeOutCubic)));
    _logoOp = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _seqCtrl, curve: const Interval(0.0, 0.15)));
    _titleOp = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _seqCtrl, curve: const Interval(0.25, 0.45)));
    _subOp = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _seqCtrl, curve: const Interval(0.4, 0.6)));
    _ringExp = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _seqCtrl, curve: const Interval(0.05, 0.35)));
    _fadeOut = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _seqCtrl, curve: const Interval(0.88, 1.0)));

    // Rocket animations derived from seqCtrl too (offset timing)
    _rocketY = Tween(begin: 1.5, end: 0.0).animate(
      CurvedAnimation(parent: _seqCtrl, curve: const Interval(0.0, 0.4, curve: Curves.easeOutCubic)));
    _rocketOp = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _seqCtrl, curve: const Interval(0.0, 0.1)));
    _exhaustS = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _seqCtrl, curve: const Interval(0.0, 0.25)));

    _startSequence();
  }

  void _startSequence() async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    _seqCtrl.forward();

    await Future.delayed(const Duration(milliseconds: 4800));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => const OnboardingScreen(),
        transitionsBuilder: (_, a, _, c) => FadeTransition(opacity: a, child: c),
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }

  @override
  void dispose() {
    _bgCtrl.dispose();
    _seqCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sz = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(children: [
        // === Starfield (isolated repaint) ===
        Positioned.fill(child: RepaintBoundary(
          child: AnimatedBuilder(
            animation: _bgCtrl,
            builder: (_, _) => CustomPaint(
              painter: SpaceBackgroundPainter(animationValue: _bgCtrl.value, starField: _starField),
              child: const SizedBox.expand(),
            ),
          ),
        )),

        // === Animated UI elements ===
        AnimatedBuilder(
          animation: Listenable.merge([_seqCtrl, _pulseCtrl, _bgCtrl]),
          builder: (context, _) => Stack(children: [
            // Ring
            Center(child: _ring(sz)),
            // Rocket
            _rocket(sz),
            // Logo + Title
            Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
              _logo(), const SizedBox(height: 24), _title(), const SizedBox(height: 8), _sub(),
            ])),
            // Loading dots
            Positioned(bottom: sz.height * 0.1, left: 0, right: 0, child: _dots()),
            // Version
            Positioned(bottom: 24, left: 0, right: 0, child: Opacity(
              opacity: _subOp.value.clamp(0.0, 1.0),
              child: Text('v1.0.0', textAlign: TextAlign.center,
                style: GameTextStyles.labelSmall.copyWith(color: GameColors.textDimmed.withAlpha(120))),
            )),
            // Fade out
            if (_fadeOut.value > 0) Positioned.fill(
              child: ColoredBox(color: GameColors.backgroundDark.withAlpha((_fadeOut.value * 255).toInt())),
            ),
          ]),
        ),
      ]),
    );
  }

  Widget _ring(Size sz) {
    final s = (_ringExp.value * sz.width * 0.8 + sin(_pulseCtrl.value * pi * 2) * 10).clamp(0.0, double.infinity);
    return SizedBox(
      width: s, height: s,
      child: DecoratedBox(decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: GameColors.cyanGlow.withAlpha((40 * (1 - _ringExp.value * 0.5)).toInt()), width: 2),
      )),
    );
  }

  Widget _rocket(Size sz) {
    return Positioned(
      left: sz.width * 0.5 - 30,
      top: sz.height * 0.42 + _rocketY.value * sz.height * 0.4 - 60,
      child: Opacity(
        opacity: _rocketOp.value.clamp(0.0, 1.0),
        child: SizedBox(width: 60, height: 120,
          child: CustomPaint(painter: _RocketPainter(exhaustScale: _exhaustS.value, anim: _bgCtrl.value))),
      ),
    );
  }

  Widget _logo() {
    final p = sin(_pulseCtrl.value * pi * 2) * 0.3 + 0.7;
    return Opacity(
      opacity: _logoOp.value.clamp(0.0, 1.0),
      child: Transform.scale(scale: _logoScale.value.clamp(0.0, 1.5),
        child: Container(width: 90, height: 90, decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [
            GameColors.cyanGlow.withAlpha((180 * p).toInt()),
            GameColors.cyanDark.withAlpha((120 * p).toInt()),
            GameColors.backgroundDark.withAlpha(60),
          ]),
        ), child: const Center(child: Icon(Icons.rocket_launch_rounded, size: 44, color: GameColors.textWhite)))),
    );
  }

  Widget _title() => Opacity(opacity: _titleOp.value.clamp(0.0, 1.0),
    child: Transform.translate(offset: Offset(0, (1 - _titleOp.value) * 20),
      child: Text('ENIGMA SPACE', style: GameTextStyles.titleHuge.copyWith(fontSize: 36))));

  Widget _sub() => Opacity(opacity: _subOp.value.clamp(0.0, 1.0),
    child: Transform.translate(offset: Offset(0, (1 - _subOp.value) * 15),
      child: Text('ADVENTURE AWAITS', style: GameTextStyles.menuText.copyWith(
        color: GameColors.cyanLight, letterSpacing: 5, fontSize: 14))));

  Widget _dots() => Opacity(opacity: _subOp.value.clamp(0.0, 1.0),
    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) {
      final d = i * 0.33;
      final p = (_bgCtrl.value * 3 % 1.0 - d).clamp(0.0, 0.34) / 0.34;
      final b = sin(p * pi);
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Transform.translate(offset: Offset(0, -b * 8),
          child: SizedBox(width: 8, height: 8,
            child: DecoratedBox(decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: GameColors.cyanGlow.withAlpha((100 + b * 155).toInt()),
            )))),
      );
    })));
}

/// Paints a simple rocket with animated exhaust flames.
class _RocketPainter extends CustomPainter {
  final double exhaustScale;
  final double anim;
  _RocketPainter({required this.exhaustScale, required this.anim});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final bt = size.height * 0.1;
    final bb = size.height * 0.65;

    // Exhaust
    if (exhaustScale > 0) {
      final fh = size.height * 0.35 * exhaustScale;
      final fl = sin(anim * pi * 20) * 3;
      canvas.drawPath(
        Path()..moveTo(cx - 12, bb)..quadraticBezierTo(cx + fl, bb + fh * 0.7, cx, bb + fh)
          ..quadraticBezierTo(cx - fl, bb + fh * 0.7, cx + 12, bb)..close(),
        Paint()..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [GameColors.orangeButton.withAlpha(200), GameColors.goldBright.withAlpha(150), GameColors.goldBright.withAlpha(0)])
          .createShader(Rect.fromLTRB(cx - 15, bb, cx + 15, bb + fh)));
      canvas.drawPath(
        Path()..moveTo(cx - 6, bb)..quadraticBezierTo(cx - fl * 0.5, bb + fh * 0.4, cx, bb + fh * 0.6)
          ..quadraticBezierTo(cx + fl * 0.5, bb + fh * 0.4, cx + 6, bb)..close(),
        Paint()..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [Colors.white.withAlpha(220), GameColors.goldShine.withAlpha(150), GameColors.goldBright.withAlpha(0)])
          .createShader(Rect.fromLTRB(cx - 8, bb, cx + 8, bb + fh * 0.6)));
    }

    // Body
    canvas.drawPath(
      Path()..moveTo(cx, bt)..quadraticBezierTo(cx + 18, bt + 20, cx + 14, bb)
        ..lineTo(cx - 14, bb)..quadraticBezierTo(cx - 18, bt + 20, cx, bt)..close(),
      Paint()..shader = const LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight,
        colors: [Color(0xFFB0B8C8), Color(0xFFD8DCE6), Color(0xFFE8ECF2), Color(0xFFB0B8C8)])
        .createShader(Rect.fromLTRB(cx - 14, bt, cx + 14, bb)));

    // Window
    canvas.drawCircle(Offset(cx, bt + 28), 7, Paint()..shader = const RadialGradient(
      center: Alignment(-0.3, -0.3), colors: [GameColors.cyanGlow, GameColors.cyanDark])
      .createShader(Rect.fromCircle(center: Offset(cx, bt + 28), radius: 7)));
    canvas.drawCircle(Offset(cx - 2, bt + 26), 2, Paint()..color = Colors.white.withAlpha(180));

    // Fins
    canvas.drawPath(Path()..moveTo(cx - 14, bb - 10)..lineTo(cx - 22, bb + 5)..lineTo(cx - 14, bb)..close(),
      Paint()..color = const Color(0xFFE74C3C));
    canvas.drawPath(Path()..moveTo(cx + 14, bb - 10)..lineTo(cx + 22, bb + 5)..lineTo(cx + 14, bb)..close(),
      Paint()..color = const Color(0xFFC0392B));

    // Nose
    canvas.drawPath(Path()..moveTo(cx, bt)..quadraticBezierTo(cx + 10, bt + 12, cx + 8, bt + 20)
      ..lineTo(cx - 8, bt + 20)..quadraticBezierTo(cx - 10, bt + 12, cx, bt)..close(),
      Paint()..color = const Color(0xFFE74C3C));
  }

  @override
  bool shouldRepaint(covariant _RocketPainter old) => old.exhaustScale != exhaustScale || old.anim != anim;
}
