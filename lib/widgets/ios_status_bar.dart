import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Custom-drawn iOS status bar matching the reference screenshot (`9:41`,
/// cellular signal bars, Wi-Fi, and battery indicator).
class IosStatusBar extends StatelessWidget {
  const IosStatusBar({
    super.key,
    required this.scale,
    this.color = Colors.white,
  });

  final double scale;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24 * scale,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24 * scale),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '9:41',
              style: TextStyle(
                color: color,
                fontFamily: 'NotoSans',
                fontSize: 11.5 * scale,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2 * scale,
                height: 1.0,
              ),
            ),
            CustomPaint(
              size: Size(50 * scale, 10 * scale),
              painter: _StatusIconsPainter(color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusIconsPainter extends CustomPainter {
  const _StatusIconsPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 50.0;
    final double sy = size.height / 10.0;
    canvas.save();
    canvas.scale(sx, sy);

    final Paint whiteFill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // 4 ascending cellular signal bars
    const List<double> heights = [3.5, 5.2, 7.0, 8.8];
    for (int i = 0; i < 4; i++) {
      final double x = i * 3.2;
      final double h = heights[i];
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, 9.2 - h, 2.1, h),
          const Radius.circular(0.7),
        ),
        whiteFill,
      );
    }

    // Wi-Fi icon (centered around x = 21.5, bottom = 9.0)
    final Paint wifiStroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35
      ..strokeCap = StrokeCap.round;

    const Offset wifiOrigin = Offset(21.5, 8.6);
    canvas.drawCircle(wifiOrigin, 0.9, whiteFill);
    canvas.drawArc(
      Rect.fromCircle(center: wifiOrigin, radius: 3.3),
      -3 * math.pi / 4,
      math.pi / 2,
      false,
      wifiStroke,
    );
    canvas.drawArc(
      Rect.fromCircle(center: wifiOrigin, radius: 5.9),
      -3 * math.pi / 4,
      math.pi / 2,
      false,
      wifiStroke,
    );

    // Battery outline + full inner charge + positive terminal nub
    final Paint batteryBorder = Paint()
      ..color = color.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(31.0, 1.3, 16.5, 7.6),
        const Radius.circular(2.0),
      ),
      batteryBorder,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(32.2, 2.4, 14.1, 5.4),
        const Radius.circular(1.1),
      ),
      whiteFill,
    );

    // Battery cap nub
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(48.1, 3.6, 1.3, 3.0),
        const Radius.circular(0.6),
      ),
      Paint()..color = color.withValues(alpha: 0.5),
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
