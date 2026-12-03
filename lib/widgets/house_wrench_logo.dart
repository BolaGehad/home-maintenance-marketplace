import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Vector reconstruction of the House-and-Wrench logo from the reference splash screen.
///
/// Designed in a 90x76 reference coordinate space matching the measured
/// bounding box in `media_1796097811638_61f19e44.jpg`.
class HouseWrenchLogo extends StatelessWidget {
  const HouseWrenchLogo({
    super.key,
    required this.width,
    required this.height,
    this.houseColor = Colors.white,
  });

  final double width;
  final double height;
  final Color houseColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _HouseWrenchPainter(houseColor: houseColor),
      ),
    );
  }
}

class _HouseWrenchPainter extends CustomPainter {
  const _HouseWrenchPainter({required this.houseColor});

  final Color houseColor;
  static const Color _wrenchColor = Color(0xFFEF9F2B);

  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 90.0;
    final double sy = size.height / 76.0;
    canvas.save();
    canvas.scale(sx, sy);

    _drawHouseOutline(canvas);
    _drawWrench(canvas);

    canvas.restore();
  }

  void _drawHouseOutline(Canvas canvas) {
    final Paint housePaint = Paint()
      ..color = houseColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Pitched roof with slight eaves overhang beyond the side walls.
    final Path roofPath = Path()
      ..moveTo(4.0, 36.5)
      ..lineTo(45.0, 4.5)
      ..lineTo(86.0, 36.5);
    canvas.drawPath(roofPath, housePaint);

    // Left wall + rounded bottom-left corner + short bottom-left return.
    final Path leftWallPath = Path()
      ..moveTo(12.5, 31.0)
      ..lineTo(12.5, 66.0)
      ..quadraticBezierTo(12.5, 72.0, 18.5, 72.0)
      ..lineTo(25.0, 72.0);
    canvas.drawPath(leftWallPath, housePaint);

    // Right wall + rounded bottom-right corner + bottom-right return.
    final Path rightWallPath = Path()
      ..moveTo(77.5, 31.0)
      ..lineTo(77.5, 66.0)
      ..quadraticBezierTo(77.5, 72.0, 71.5, 72.0)
      ..lineTo(50.0, 72.0);
    canvas.drawPath(rightWallPath, housePaint);
  }

  void _drawWrench(Canvas canvas) {
    final Paint wrenchPaint = Paint()
      ..color = _wrenchColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Clip the bottom of the wrench flush with the bottom outer edge of the
    // white house outline (y = 72.0 + 2.7 = 74.7), matching the reference.
    canvas.save();
    canvas.clipRect(const Rect.fromLTWH(0, 0, 90, 74.7));

    // Draw the wrench rotated -45 degrees (pointing up-right) around its head center.
    canvas.translate(51.5, 45.5);
    canvas.rotate(-math.pi / 4);

    // Handle extending down-left (-x direction) past the clip line so it ends
    // cleanly flush with the bottom of the house outline.
    final Path handlePath = Path()
      ..addRRect(
        RRect.fromLTRBR(
          -44.0,
          -4.6,
          -7.0,
          4.6,
          const Radius.circular(2.0),
        ),
      );

    // Larger wrench head with wider, open-end C-jaw facing upper-right (+x)
    const double headRadius = 13.4;
    final Path headOuter = Path()
      ..addOval(Rect.fromCircle(center: Offset.zero, radius: headRadius));

    // Wide jaw opening with a slightly rounded inner base
    final Path jawCutout = Path()
      ..moveTo(0.0, -5.8)
      ..lineTo(15.0, -7.2)
      ..lineTo(15.0, 7.2)
      ..lineTo(0.0, 5.8)
      ..quadraticBezierTo(-4.2, 0.0, 0.0, -5.8)
      ..close();

    final Path headWithJaw = Path.combine(
      PathOperation.difference,
      headOuter,
      jawCutout,
    );

    final Path fullWrench = Path.combine(
      PathOperation.union,
      handlePath,
      headWithJaw,
    );

    canvas.drawPath(fullWrench, wrenchPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
