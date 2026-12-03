import 'package:flutter/material.dart';

enum SocialProvider {
  apple,
  google,
}

/// Outlined social sign-in button ("متابعة باستخدام Apple / Google")
/// matching Screen 5.
class SocialAuthButton extends StatelessWidget {
  const SocialAuthButton({
    super.key,
    required this.scale,
    required this.provider,
    this.onTap,
  });

  final double scale;
  final SocialProvider provider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final String label = provider == SocialProvider.apple
        ? 'متابعة باستخدام Apple'
        : 'متابعة باستخدام Google';

    return Container(
      height: 39.0 * scale,
      decoration: BoxDecoration(
        color: const Color(0xFFF6F8F9),
        borderRadius: BorderRadius.circular(11.0 * scale),
        border: Border.all(
          color: const Color(0xFFD0D8DC),
          width: 1.0 * scale,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(11.0 * scale),
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: const Color(0xFF14191D),
                    fontFamily: 'NotoKufiArabic',
                    fontFamilyFallback: const ['NotoSans'],
                    fontSize: 10.6 * scale,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(width: 10.0 * scale),
              if (provider == SocialProvider.apple)
                Icon(
                  Icons.apple,
                  color: const Color(0xFF111111),
                  size: 18.5 * scale,
                )
              else
                CustomPaint(
                  size: Size(15.5 * scale, 15.5 * scale),
                  painter: _GoogleGPainter(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoogleGPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.width / 24.0;
    canvas.save();
    canvas.scale(s, s);

    const Rect circle = Rect.fromLTWH(2.5, 2.5, 19, 19);
    const double stroke = 4.0;

    // Red (top)
    canvas.drawArc(
      circle,
      -2.45,
      1.7,
      false,
      Paint()
        ..color = const Color(0xFFEA4335)
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    // Yellow (left)
    canvas.drawArc(
      circle,
      2.45,
      1.38,
      false,
      Paint()
        ..color = const Color(0xFFFBBC05)
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    // Green (bottom)
    canvas.drawArc(
      circle,
      0.85,
      1.6,
      false,
      Paint()
        ..color = const Color(0xFF34A853)
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    // Blue (right + horizontal bar)
    canvas.drawArc(
      circle,
      -0.1,
      0.98,
      false,
      Paint()
        ..color = const Color(0xFF4285F4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    canvas.drawLine(
      const Offset(12.2, 12.0),
      const Offset(21.4, 12.0),
      Paint()
        ..color = const Color(0xFF4285F4)
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.butt,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
