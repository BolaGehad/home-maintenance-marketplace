import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 20: Request Sent / Pending Offer ("تم إرسال طلب الخدمة")
class RequestSentScreen extends StatelessWidget {
  const RequestSentScreen({
    super.key,
    this.onBack,
    this.onTrackOrder,
    this.onCancelOrder,
  });

  final VoidCallback? onBack;
  final VoidCallback? onTrackOrder;
  final VoidCallback? onCancelOrder;

  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF2F3),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double w = constraints.maxWidth;
          final double h = constraints.maxHeight;
          final double scale =
              math.min(w / _refWidth, h / _refHeight).clamp(0.5, 4.0);
          final double yScale = h / _refHeight;

          return Container(
            width: w,
            height: h,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFEEF1F3),
                  Color(0xFFF3F6F7),
                  Color(0xFFECEFF1),
                ],
                stops: [0.0, 0.55, 1.0],
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  top: 8.0 * yScale,
                  child: IosStatusBar(
                    scale: scale,
                    color: const Color(0xFF111827),
                  ),
                ),

                Positioned(
                  left: 16.0 * scale,
                  top: 40.0 * yScale,
                  child: GestureDetector(
                    onTap: onBack ?? () => Navigator.of(context).maybePop(),
                    behavior: HitTestBehavior.opaque,
                    child: Icon(
                      Icons.arrow_back,
                      color: const Color(0xFF1F4A4E),
                      size: 20.0 * scale,
                    ),
                  ),
                ),

                // Clipboard + clock vector illustration
                Positioned(
                  left: 0,
                  right: 0,
                  top: 94.0 * yScale,
                  child: Center(
                    child: CustomPaint(
                      size: Size(124.0 * scale, 114.0 * scale),
                      painter: _SentClipboardPainter(),
                    ),
                  ),
                ),

                // Title & Subtitle & Status Pill
                Positioned(
                  left: 20.0 * scale,
                  right: 20.0 * scale,
                  top: 234.0 * yScale,
                  child: Column(
                    children: [
                      Text(
                        'تم إرسال طلب الخدمة',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 18.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 10.0 * scale),
                      Text(
                        'تم إرسال طلبك إلى\nم/ أحمد السيد وسيتم الرد عليك\nبعرض سعر خلال وقت قصير.',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF4B595C),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 11.2 * scale,
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: 18.0 * scale),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 18.0 * scale,
                          vertical: 8.0 * scale,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFDF2DA),
                          borderRadius: BorderRadius.circular(18.0 * scale),
                          border: Border.all(
                            color: const Color(0xFFF2D49B),
                            width: 1.0 * scale,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'في انتظار العرض',
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: const Color(0xFFB4690E),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 11.0 * scale,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 6.0 * scale),
                            Icon(
                              Icons.access_time,
                              color: const Color(0xFFD97706),
                              size: 15.0 * scale,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Primary CTA: "متابعة الطلب"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 520.0 * yScale,
                  height: 46.0 * scale,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(23.0 * scale),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF167F7A),
                          Color(0xFF0E716D),
                        ],
                      ),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(23.0 * scale),
                        onTap: onTrackOrder,
                        child: Center(
                          child: Text(
                            'متابعة الطلب',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 13.5 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Secondary: "إلغاء الطلب"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 584.0 * yScale,
                  child: Center(
                    child: GestureDetector(
                      onTap: onCancelOrder,
                      child: Text(
                        'إلغاء الطلب',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF1F4A4E),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 11.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SentClipboardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 124.0;
    final double sy = size.height / 114.0;
    canvas.save();
    canvas.scale(sx, sy);

    // Pale mint backdrop circle
    canvas.drawCircle(
      const Offset(62, 57),
      46,
      Paint()..color = const Color(0xFFD3EFE6).withValues(alpha: 0.75),
    );

    // Clipboard tilted slightly
    canvas.save();
    canvas.translate(58, 54);
    canvas.rotate(-0.12);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-28, -36, 56, 72),
        const Radius.circular(8),
      ),
      Paint()..color = const Color(0xFF157671),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-23, -29, 46, 59),
        const Radius.circular(5),
      ),
      Paint()..color = Colors.white,
    );
    // Top clip
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-12, -39, 24, 10),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFF0E5A56),
    );
    // Lines
    final Paint linePaint = Paint()
      ..color = const Color(0xFFD0DCE0)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(-14, -14), const Offset(14, -14), linePaint);
    canvas.drawLine(const Offset(-14, -4), const Offset(10, -4), linePaint);
    canvas.drawLine(const Offset(-14, 6), const Offset(14, 6), linePaint);
    canvas.restore();

    // Amber clock badge on bottom-right
    const Offset clockCenter = Offset(88, 72);
    canvas.drawCircle(clockCenter, 19, Paint()..color = Colors.white);
    canvas.drawCircle(
      clockCenter,
      16,
      Paint()
        ..color = const Color(0xFFEF9F2B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.2,
    );
    final Paint hand = Paint()
      ..color = const Color(0xFFEF9F2B)
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(clockCenter, const Offset(88, 63), hand);
    canvas.drawLine(clockCenter, const Offset(95, 74), hand);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
