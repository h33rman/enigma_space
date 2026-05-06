import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/game_colors.dart';

/// Star data model for the starfield.
class Star {
  final double x, y, radius, brightness, twinkleSpeed;
  const Star({required this.x, required this.y, required this.radius, required this.brightness, required this.twinkleSpeed});
}

/// Nebula data model.
class Nebula {
  final double x, y, radius;
  final Color color;
  const Nebula({required this.x, required this.y, required this.radius, required this.color});
}

/// Pre-generated star data — created once, reused across paints.
class StarField {
  final List<Star> stars;
  final List<Nebula> nebulae;

  StarField._({required this.stars, required this.nebulae});

  factory StarField.generate({int starCount = 60, int nebulaCount = 3}) {
    return StarField._(
      stars: _generateStars(starCount),
      nebulae: _generateNebulae(nebulaCount),
    );
  }

  static List<Star> _generateStars(int count) {
    final random = Random(42);
    return List.generate(count, (i) => Star(
      x: random.nextDouble(),
      y: random.nextDouble(),
      radius: random.nextDouble() * 1.8 + 0.3,
      brightness: random.nextDouble(),
      twinkleSpeed: random.nextDouble() * 2 + 0.5,
    ));
  }

  static List<Nebula> _generateNebulae(int count) {
    final random = Random(99);
    const colors = [GameColors.backgroundAccent, GameColors.cyanDark, GameColors.planetPurple];
    return List.generate(count, (i) => Nebula(
      x: random.nextDouble(),
      y: random.nextDouble() * 0.6,
      radius: random.nextDouble() * 0.2 + 0.1,
      color: colors[i % 3],
    ));
  }
}

/// Optimized painter — receives pre-generated star data, no allocations in paint().
class SpaceBackgroundPainter extends CustomPainter {
  final double animationValue;
  final StarField starField;

  const SpaceBackgroundPainter({
    required this.animationValue,
    required this.starField,
  });

  @override
  void paint(Canvas canvas, Size size) {
    _paintBackground(canvas, size);
    _paintNebulae(canvas, size);
    _paintStars(canvas, size);
  }

  void _paintBackground(Canvas canvas, Size size) {
    final bgRect = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.drawRect(bgRect, Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF1A0A3E), Color(0xFF0F0828), Color(0xFF0A0618), Color(0xFF050310)],
        stops: [0.0, 0.3, 0.7, 1.0],
      ).createShader(bgRect));
  }

  void _paintNebulae(Canvas canvas, Size size) {
    for (final nebula in starField.nebulae) {
      final center = Offset(nebula.x * size.width, nebula.y * size.height);
      final radius = nebula.radius * size.width;
      canvas.drawCircle(center, radius, Paint()
        ..shader = RadialGradient(
          colors: [nebula.color.withAlpha(25), nebula.color.withAlpha(8), nebula.color.withAlpha(0)],
          stops: const [0.0, 0.5, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: radius)));
    }
  }

  void _paintStars(Canvas canvas, Size size) {
    final paint = Paint();
    for (final star in starField.stars) {
      final twinkle = (sin(animationValue * pi * 2 * star.twinkleSpeed + star.brightness * pi * 2) + 1) / 2;
      final alpha = (100 + (155 * twinkle * star.brightness)).clamp(0.0, 255.0).toInt();
      final pos = Offset(star.x * size.width, star.y * size.height);
      final r = star.radius * twinkle.clamp(0.5, 1.0);

      paint.color = Colors.white.withAlpha(alpha);
      canvas.drawCircle(pos, r, paint);

      if (star.radius > 1.4) {
        paint.color = Colors.white.withAlpha((alpha * 0.9).toInt());
        canvas.drawCircle(pos, r * 0.4, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant SpaceBackgroundPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
