import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/game_colors.dart';

/// Paints decorative planets, asteroids, and a UFO for the home screen.
class PlanetsPainter extends CustomPainter {
  final double animationValue;

  PlanetsPainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    _drawPlanetTopRight(canvas, size);
    _drawPlanetBottomLeft(canvas, size);
    _drawSmallPlanet(canvas, size);
    _drawUFO(canvas, size);
    _drawAsteroids(canvas, size);
  }

  void _drawPlanetTopRight(Canvas canvas, Size size) {
    final cx = size.width * 0.88;
    final cy = size.height * 0.06;
    final r = size.width * 0.12;

    // Planet body
    final planetPaint =
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-0.3, -0.3),
            colors: [
              GameColors.planetBlue.withAlpha(200),
              GameColors.planetBlue.withAlpha(150),
              const Color(0xFF1A3366),
            ],
          ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: r));
    canvas.drawCircle(Offset(cx, cy), r, planetPaint);

    // Surface details — craters
    final craterPaint =
        Paint()
          ..color = const Color(0xFF0F2244).withAlpha(80)
          ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx - r * 0.2, cy + r * 0.1), r * 0.15, craterPaint);
    canvas.drawCircle(Offset(cx + r * 0.3, cy - r * 0.2), r * 0.1, craterPaint);

    // Glow ring
    final glowPaint =
        Paint()
          ..color = GameColors.cyanGlow.withAlpha(25)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawCircle(Offset(cx, cy), r + 4, glowPaint);
  }

  void _drawPlanetBottomLeft(Canvas canvas, Size size) {
    final cx = size.width * 0.08;
    final cy = size.height * 0.82;
    final r = size.width * 0.18;

    // Large dark planet (partially off-screen)
    final planetPaint =
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(0.2, -0.3),
            colors: [
              const Color(0xFF4A3A5C),
              const Color(0xFF2A1A3C),
              const Color(0xFF1A0A2C),
            ],
          ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: r));
    canvas.drawCircle(Offset(cx, cy), r, planetPaint);

    // Surface texture — craters
    final craterPaint =
        Paint()
          ..color = const Color(0xFF3A2A4C).withAlpha(120)
          ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx + r * 0.3, cy - r * 0.2), r * 0.12, craterPaint);
    canvas.drawCircle(Offset(cx + r * 0.5, cy - r * 0.4), r * 0.08, craterPaint);
    canvas.drawCircle(Offset(cx + r * 0.1, cy - r * 0.5), r * 0.06, craterPaint);
  }

  void _drawSmallPlanet(Canvas canvas, Size size) {
    // Small floating planet top-left area
    final bobOffset = sin(animationValue * pi * 2) * 4;
    final cx = size.width * 0.15;
    final cy = size.height * 0.08 + bobOffset;
    final r = size.width * 0.04;

    final planetPaint =
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-0.4, -0.4),
            colors: [
              GameColors.planetPurple.withAlpha(200),
              const Color(0xFF3A2A5A),
            ],
          ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: r));
    canvas.drawCircle(Offset(cx, cy), r, planetPaint);

    // Glow
    final glowPaint =
        Paint()
          ..color = GameColors.planetPurple.withAlpha(30)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawCircle(Offset(cx, cy), r + 3, glowPaint);
  }

  void _drawUFO(Canvas canvas, Size size) {
    final bobOffset = sin(animationValue * pi * 2 * 0.7 + 1) * 5;
    final cx = size.width * 0.25;
    final cy = size.height * 0.15 + bobOffset;

    // UFO body — oval
    final bodyPaint =
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF8888AA),
              const Color(0xFF555577),
              const Color(0xFF333355),
            ],
          ).createShader(
            Rect.fromCenter(center: Offset(cx, cy), width: 40, height: 14),
          );

    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, cy), width: 40, height: 14),
      bodyPaint,
    );

    // Dome
    final domePaint =
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              GameColors.cyanGlow.withAlpha(180),
              GameColors.cyanDark.withAlpha(100),
            ],
          ).createShader(
            Rect.fromCenter(
              center: Offset(cx, cy - 7),
              width: 18,
              height: 14,
            ),
          );

    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, cy - 7), width: 18, height: 14),
      domePaint,
    );

    // Beam of light
    final beamPath =
        Path()
          ..moveTo(cx - 8, cy + 7)
          ..lineTo(cx + 8, cy + 7)
          ..lineTo(cx + 15, cy + 30)
          ..lineTo(cx - 15, cy + 30)
          ..close();

    final beamPaint =
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              GameColors.cyanGlow.withAlpha(40),
              GameColors.cyanGlow.withAlpha(0),
            ],
          ).createShader(
            Rect.fromLTRB(cx - 15, cy + 7, cx + 15, cy + 30),
          );
    canvas.drawPath(beamPath, beamPaint);
  }

  void _drawAsteroids(Canvas canvas, Size size) {
    final random = Random(77);
    final asteroids = [
      Offset(size.width * 0.3, size.height * 0.88),
      Offset(size.width * 0.45, size.height * 0.92),
      Offset(size.width * 0.6, size.height * 0.87),
      Offset(size.width * 0.75, size.height * 0.91),
    ];

    for (final pos in asteroids) {
      final rockSize = 8.0 + random.nextDouble() * 12;
      final rockPaint =
          Paint()
            ..shader = RadialGradient(
              center: const Alignment(-0.3, -0.4),
              colors: [
                GameColors.planetBrown.withAlpha(200),
                const Color(0xFF4A3A2A),
                const Color(0xFF2A1A10),
              ],
            ).createShader(
              Rect.fromCircle(center: pos, radius: rockSize),
            );

      // Irregular shape using path
      final path = Path();
      final points = 7;
      for (int i = 0; i <= points; i++) {
        final angle = (i / points) * pi * 2;
        final r = rockSize * (0.7 + random.nextDouble() * 0.3);
        final x = pos.dx + cos(angle) * r;
        final y = pos.dy + sin(angle) * r;
        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      path.close();
      canvas.drawPath(path, rockPaint);
    }
  }

  @override
  bool shouldRepaint(covariant PlanetsPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
