import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Custom circular loading ring matching the reference splash screen.
class SplashLoadingIndicator extends StatefulWidget {
  const SplashLoadingIndicator({
    super.key,
    required this.size,
  });

  final double size;

  @override
  State<SplashLoadingIndicator> createState() => _SplashLoadingIndicatorState();
}

class _SplashLoadingIndicatorState extends State<SplashLoadingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _LoadingRingPainter(
              rotation: _controller.value * 2 * math.pi,
            ),
          );
        },
      ),
    );
  }
}

class _LoadingRingPainter extends CustomPainter {
  const _LoadingRingPainter({required this.rotation});

  final double rotation;

  @override
  void paint(Canvas canvas, Size size) {
    final double strokeWidth = size.width * (2.8 / 34.0);
    final Rect arcRect = Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: (size.width - strokeWidth) / 2,
    );

    // Subtle translucent track ring
    final Paint trackPaint = Paint()
      ..color = const Color(0xFF83B9C1).withValues(alpha: 0.48)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawArc(arcRect, 0, 2 * math.pi, false, trackPaint);

    // Bright active arc (~115 degrees) starting at top (-pi/2)
    final Paint arcPaint = Paint()
      ..color = const Color(0xFFDEF7FF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      arcRect,
      -math.pi / 2 + rotation,
      math.pi * 0.64,
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _LoadingRingPainter oldDelegate) =>
      oldDelegate.rotation != rotation;
}
