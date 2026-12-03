import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/auth_input_field.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 8: Reset Password ("استعادة كلمة المرور")
///
/// Reconstructed from panel 8 of `media_1796101411852_85d1fff1.jpg`.
class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({
    super.key,
    this.onBack,
    this.onSendResetLink,
    this.onBackToLogin,
  });

  final VoidCallback? onBack;
  final VoidCallback? onSendResetLink;
  final VoidCallback? onBackToLogin;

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
                // Top dark iOS Status Bar
                Positioned(
                  left: 0,
                  right: 0,
                  top: 8.0 * yScale,
                  child: IosStatusBar(
                    scale: scale,
                    color: const Color(0xFF111827),
                  ),
                ),

                // Top-left back arrow
                Positioned(
                  left: 16.0 * scale,
                  top: 42.0 * yScale,
                  child: GestureDetector(
                    onTap: onBack ?? () => Navigator.of(context).maybePop(),
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: EdgeInsets.all(4.0 * scale),
                      child: Icon(
                        Icons.arrow_back,
                        color: const Color(0xFF1F4A4E),
                        size: 20.0 * scale,
                      ),
                    ),
                  ),
                ),

                // Center padlock + refresh vector icon
                Positioned(
                  left: 0,
                  right: 0,
                  top: 86.0 * yScale,
                  child: Center(
                    child: CustomPaint(
                      size: Size(96.0 * scale, 88.0 * scale),
                      painter: _ResetLockPainter(),
                    ),
                  ),
                ),

                // Title & Subtitle
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 194.0 * yScale,
                  child: Column(
                    children: [
                      Text(
                        'استعادة كلمة المرور',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 19.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 8.0 * scale),
                      Text(
                        'أدخل رقم الجوال أو البريد الإلكتروني\nالمرتبط بحسابك وسنرسل لك رابطًا\nإعادة تعيين كلمة المرور.',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF5E6B6E),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.6 * scale,
                          fontWeight: FontWeight.w500,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),

                // Input Field
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 326.0 * yScale,
                  child: AuthInputField(
                    scale: scale,
                    label: 'رقم الجوال أو البريد الإلكتروني',
                    hintText: 'أدخل رقم الجوال أو البريد الإلكتروني',
                    icon: Icons.mail_outline,
                    keyboardType: TextInputType.emailAddress,
                  ),
                ),

                // Primary CTA pill button: "إرسال رابط الاستعادة ->"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 522.0 * yScale,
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
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color(0xFF0F7464).withValues(alpha: 0.22),
                          blurRadius: 12.0 * scale,
                          offset: Offset(0, 4.0 * scale),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(23.0 * scale),
                        onTap: onSendResetLink,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  'إرسال رابط الاستعادة',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'NotoKufiArabic',
                                    fontFamilyFallback: const ['NotoSans'],
                                    fontSize: 13.0 * scale,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8.0 * scale),
                              Icon(
                                Icons.arrow_forward,
                                color: Colors.white,
                                size: 17.0 * scale,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Footer link: "العودة إلى تسجيل الدخول"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 586.0 * yScale,
                  child: Center(
                    child: GestureDetector(
                      onTap: onBackToLogin ??
                          () => Navigator.of(context).maybePop(),
                      child: Text(
                        'العودة إلى تسجيل الدخول',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF0F7464),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.5 * scale,
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.underline,
                          decorationColor: const Color(0xFF0F7464),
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

class _ResetLockPainter extends CustomPainter {
  static const Color _teal = Color(0xFF0F7464);

  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 96.0;
    final double sy = size.height / 88.0;
    canvas.save();
    canvas.scale(sx, sy);

    // Subtle ground shadow
    canvas.drawOval(
      const Rect.fromLTWH(16, 70, 62, 10),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.06)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );

    // Padlock shackle
    final Paint shacklePaint = Paint()
      ..color = _teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7.5
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      const Rect.fromLTWH(28, 8, 30, 38),
      math.pi,
      math.pi,
      false,
      shacklePaint,
    );
    canvas.drawLine(const Offset(28, 27), const Offset(28, 35), shacklePaint);
    canvas.drawLine(const Offset(58, 27), const Offset(58, 35), shacklePaint);

    // Padlock body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(17, 33, 52, 40),
        const Radius.circular(8),
      ),
      Paint()..color = _teal,
    );

    // White keyhole
    canvas.drawCircle(
      const Offset(43, 49),
      4.2,
      Paint()..color = Colors.white,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(40.8, 51, 4.4, 9.5),
        const Radius.circular(2),
      ),
      Paint()..color = Colors.white,
    );

    // Circular refresh badge on bottom-right
    const Offset badgeCenter = Offset(68, 63);
    canvas.drawCircle(
      badgeCenter,
      15.5,
      Paint()..color = const Color(0xFFF3F6F7),
    );
    canvas.drawArc(
      Rect.fromCircle(center: badgeCenter, radius: 11.5),
      -0.3,
      math.pi * 1.65,
      false,
      Paint()
        ..color = _teal
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round,
    );

    // Arrowhead on refresh arc
    final Path arrowHead = Path()
      ..moveTo(76, 54)
      ..lineTo(83, 56)
      ..lineTo(78, 62)
      ..close();
    canvas.drawPath(arrowHead, Paint()..color = _teal);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
