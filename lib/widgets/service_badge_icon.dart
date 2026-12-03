import 'dart:math' as math;
import 'package:flutter/material.dart';

enum ServiceBadgeType {
  tools,
  electricity,
  airConditioning,
  plumbing,
  painting,
  carpentry,
  appliances,
  other,
}

/// Bare vector service icon without circular background (used in Home & Categories).
class ServiceGlyphIcon extends StatelessWidget {
  const ServiceGlyphIcon({
    super.key,
    required this.type,
    required this.size,
  });

  final ServiceBadgeType type;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _ServiceGlyphPainter(type: type),
      ),
    );
  }
}

/// Circular floating service icon badge matching Screen 2.
class ServiceBadgeIcon extends StatelessWidget {
  const ServiceBadgeIcon({
    super.key,
    required this.type,
    required this.size,
  });

  final ServiceBadgeType type;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFC8EFE4),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.75),
          width: size * 0.04,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F7464).withValues(alpha: 0.08),
            blurRadius: size * 0.18,
            offset: Offset(0, size * 0.06),
          ),
        ],
      ),
      child: Center(
        child: CustomPaint(
          size: Size(size * 0.56, size * 0.56),
          painter: _ServiceGlyphPainter(type: type),
        ),
      ),
    );
  }
}

class _ServiceGlyphPainter extends CustomPainter {
  const _ServiceGlyphPainter({required this.type});

  final ServiceBadgeType type;

  static const Color _teal = Color(0xFF0F7464);
  static const Color _orange = Color(0xFFEF9F2B);

  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 24.0;
    final double sy = size.height / 24.0;
    canvas.save();
    canvas.scale(sx, sy);

    switch (type) {
      case ServiceBadgeType.tools:
        _drawTools(canvas);
      case ServiceBadgeType.electricity:
        _drawLightning(canvas);
      case ServiceBadgeType.airConditioning:
        _drawAcUnit(canvas);
      case ServiceBadgeType.plumbing:
        _drawFaucet(canvas);
      case ServiceBadgeType.painting:
        _drawPaintRoller(canvas);
      case ServiceBadgeType.carpentry:
        _drawHammerAndSaw(canvas);
      case ServiceBadgeType.appliances:
        _drawWashingMachine(canvas);
      case ServiceBadgeType.other:
        _drawMoreDots(canvas);
    }

    canvas.restore();
  }

  void _drawTools(Canvas canvas) {
    final Paint fill = Paint()
      ..color = _teal
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // 1. Wrench (bottom-left to top-right, -45 deg)
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(-math.pi / 4);

    final Path handle = Path()
      ..addRRect(
        RRect.fromLTRBR(-10.0, -1.6, 5.5, 1.6, const Radius.circular(1.4)),
      );
    final Path headOuter = Path()
      ..addOval(Rect.fromCircle(center: const Offset(6.5, 0), radius: 3.8));
    final Path jawCutout = Path()
      ..moveTo(6.2, -1.7)
      ..lineTo(11.0, -2.2)
      ..lineTo(11.0, 2.2)
      ..lineTo(6.2, 1.7)
      ..quadraticBezierTo(4.6, 0.0, 6.2, -1.7)
      ..close();
    final Path wrenchHead =
        Path.combine(PathOperation.difference, headOuter, jawCutout);
    final Path wrench = Path.combine(PathOperation.union, handle, wrenchHead);
    canvas.drawPath(wrench, fill);
    canvas.restore();

    // 2. Screwdriver (top-left to bottom-right, +45 deg)
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(math.pi / 4);

    // Thick handle on top-left (-x)
    canvas.drawRRect(
      RRect.fromLTRBR(-10.2, -2.1, -2.5, 2.1, const Radius.circular(1.5)),
      fill,
    );
    // Thin shaft + flathead tip on bottom-right (+x)
    canvas.drawRRect(
      RRect.fromLTRBR(-2.5, -0.8, 8.5, 0.8, const Radius.circular(0.4)),
      fill,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(8.0, -1.5, 10.5, 1.5, const Radius.circular(0.5)),
      fill,
    );
    canvas.restore();
  }

  void _drawLightning(Canvas canvas) {
    final Path bolt = Path()
      ..moveTo(13.5, 1.8)
      ..lineTo(5.2, 13.0)
      ..lineTo(11.3, 13.0)
      ..lineTo(9.8, 22.2)
      ..lineTo(18.8, 10.5)
      ..lineTo(12.5, 10.5)
      ..close();

    canvas.drawPath(bolt, Paint()..color = _orange);
  }

  void _drawAcUnit(Canvas canvas) {
    final Paint fill = Paint()
      ..color = _teal
      ..style = PaintingStyle.fill;

    // Main split AC body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(1.5, 4.5, 21.0, 10.2),
        const Radius.circular(2.4),
      ),
      fill,
    );

    // Subtle upper panel seam + louver slot in mint background color
    final Paint cutout = Paint()
      ..color = const Color(0xFFC8EFE4)
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(3.8, 11.0, 16.4, 2.2),
        const Radius.circular(1.0),
      ),
      cutout,
    );
    // Small indicator LED dot
    canvas.drawCircle(const Offset(18.5, 7.2), 0.9, cutout);

    // 5 airflow dashes underneath
    const List<double> xs = [5.0, 8.5, 12.0, 15.5, 19.0];
    for (final double x in xs) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 0.8, 17.2, 1.6, 2.6),
          const Radius.circular(0.8),
        ),
        fill,
      );
    }
  }

  void _drawFaucet(Canvas canvas) {
    final Paint fill = Paint()
      ..color = _teal
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Left horizontal pipe + thick body + curved downward spout
    final Path body = Path()
      ..moveTo(2.5, 10.5)
      ..lineTo(15.0, 10.5)
      ..quadraticBezierTo(19.5, 10.5, 19.5, 15.0)
      ..lineTo(19.5, 16.5)
      ..lineTo(16.0, 16.5)
      ..lineTo(16.0, 15.2)
      ..quadraticBezierTo(16.0, 13.8, 14.5, 13.8)
      ..lineTo(2.5, 13.8)
      ..close();
    canvas.drawPath(body, fill);

    // Left pipe flange
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(2.0, 9.5, 2.4, 5.3),
        const Radius.circular(1.0),
      ),
      fill,
    );

    // Top valve stem + wide T-handle
    canvas.drawRect(const Rect.fromLTWH(9.8, 6.2, 2.8, 4.5), fill);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(6.5, 4.2, 9.4, 2.4),
        const Radius.circular(1.2),
      ),
      fill,
    );

    // Water drop below spout
    final Path drop = Path()
      ..moveTo(17.75, 18.0)
      ..quadraticBezierTo(19.7, 20.4, 19.3, 21.6)
      ..arcToPoint(
        const Offset(16.2, 21.6),
        radius: const Radius.circular(1.6),
        clockwise: true,
      )
      ..quadraticBezierTo(15.8, 20.4, 17.75, 18.0)
      ..close();
    canvas.drawPath(drop, fill);
  }

  void _drawPaintRoller(Canvas canvas) {
    final Paint orange = Paint()
      ..color = _orange
      ..style = PaintingStyle.fill;
    final Paint stroke = Paint()
      ..color = _orange
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Paint roller cylinder
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(4, 3.5, 14, 6),
        const Radius.circular(2),
      ),
      orange,
    );
    // Roller handle frame
    final Path frame = Path()
      ..moveTo(18, 6.5)
      ..lineTo(20.5, 6.5)
      ..lineTo(20.5, 11.5)
      ..lineTo(11, 11.5)
      ..lineTo(11, 15.0);
    canvas.drawPath(frame, stroke);
    // Handle grip
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(9.2, 15.0, 3.6, 6.5),
        const Radius.circular(1.4),
      ),
      orange,
    );
  }

  void _drawHammerAndSaw(Canvas canvas) {
    final Paint orange = Paint()
      ..color = _orange
      ..style = PaintingStyle.fill;

    // Crossed hammer + chisel/axe
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(-math.pi / 4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-1.5, -6, 3, 16),
        const Radius.circular(1.2),
      ),
      orange,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-5.5, -8.5, 11, 4.2),
        const Radius.circular(1.5),
      ),
      orange,
    );
    canvas.restore();

    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(math.pi / 4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-1.4, -8, 2.8, 17),
        const Radius.circular(1.2),
      ),
      orange,
    );
    canvas.restore();
  }

  void _drawWashingMachine(Canvas canvas) {
    final Paint teal = Paint()
      ..color = _teal
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(4, 2.5, 16, 19),
        const Radius.circular(2.6),
      ),
      teal,
    );
    // Control panel line
    canvas.drawLine(
      const Offset(4, 6.8),
      const Offset(20, 6.8),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 1.2,
    );
    // Drum circle
    canvas.drawCircle(
      const Offset(12, 14),
      4.4,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
  }

  void _drawMoreDots(Canvas canvas) {
    final Paint teal = Paint()..color = _teal;
    canvas.drawCircle(const Offset(5.5, 12), 2.1, teal);
    canvas.drawCircle(const Offset(12.0, 12), 2.1, teal);
    canvas.drawCircle(const Offset(18.5, 12), 2.1, teal);
  }

  @override
  bool shouldRepaint(covariant _ServiceGlyphPainter oldDelegate) =>
      oldDelegate.type != type;
}
