import 'package:flutter/material.dart';
import '../theme/game_colors.dart';
import '../theme/game_text_styles.dart';

/// A golden, shiny button with 3D depth effect — like the "START" button.
class GoldenButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final double width;
  final double height;

  const GoldenButton({
    super.key,
    required this.text,
    this.onPressed,
    this.width = 220,
    this.height = 60,
  });

  @override
  State<GoldenButton> createState() => _GoldenButtonState();
}

class _GoldenButtonState extends State<GoldenButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _shineController;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _shineController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _shineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed?.call();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedBuilder(
        animation: _shineController,
        builder: (context, child) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 80),
            width: widget.width,
            height: widget.height,
            transform:
                Matrix4.identity()..translateByDouble(0.0, _isPressed ? 3.0 : 0.0, 0.0, 0.0),
            child: CustomPaint(
              painter: _GoldenButtonPainter(
                shineProgress: _shineController.value,
                isPressed: _isPressed,
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: _isPressed ? 0 : 3),
                  child: Text(widget.text, style: GameTextStyles.buttonText),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _GoldenButtonPainter extends CustomPainter {
  final double shineProgress;
  final bool isPressed;

  _GoldenButtonPainter({
    required this.shineProgress,
    required this.isPressed,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(30));

    // Shadow (when not pressed)
    if (!isPressed) {
      final shadowRRect = RRect.fromRectAndRadius(
        rect.translate(0, 4),
        const Radius.circular(30),
      );
      canvas.drawRRect(
        shadowRRect,
        Paint()..color = GameColors.goldShadow.withAlpha(180),
      );
    }

    // Main button body
    final bodyPaint =
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFD54F),
              Color(0xFFFF9800),
              Color(0xFFE65100),
            ],
            stops: [0.0, 0.5, 1.0],
          ).createShader(rect);
    canvas.drawRRect(rrect, bodyPaint);

    // Inner highlight
    final highlightRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(3, 2, size.width - 6, size.height * 0.45),
      const Radius.circular(28),
    );
    canvas.drawRRect(
      highlightRect,
      Paint()..color = GameColors.goldShine.withAlpha(100),
    );

    // Border
    canvas.drawRRect(
      rrect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = GameColors.goldBright.withAlpha(180),
    );

    // Traveling shine effect
    final shineX = -size.width * 0.4 + shineProgress * (size.width * 1.8);
    final shinePaint =
        Paint()
          ..shader = LinearGradient(
            colors: [
              Colors.white.withAlpha(0),
              Colors.white.withAlpha(50),
              Colors.white.withAlpha(0),
            ],
            stops: const [0.0, 0.5, 1.0],
          ).createShader(
            Rect.fromLTWH(shineX, 0, size.width * 0.4, size.height),
          );

    canvas.save();
    canvas.clipRRect(rrect);
    canvas.drawRect(
      Rect.fromLTWH(shineX, 0, size.width * 0.4, size.height),
      shinePaint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _GoldenButtonPainter oldDelegate) {
    return oldDelegate.shineProgress != shineProgress ||
        oldDelegate.isPressed != isPressed;
  }
}
