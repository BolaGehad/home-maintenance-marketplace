import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 7: OTP Verification ("التحقق من الرمز")
///
/// Reconstructed from panel 7 of `media_1796101411852_85d1fff1.jpg`.
class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({
    super.key,
    this.phoneNumber = '05XXXXXXXX',
    this.onBack,
    this.onVerify,
    this.onResend,
  });

  final String phoneNumber;
  final VoidCallback? onBack;
  final ValueChanged<String>? onVerify;
  final VoidCallback? onResend;

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  final List<TextEditingController> _controllers = [
    TextEditingController(text: '2'),
    TextEditingController(text: '7'),
    TextEditingController(text: '4'),
    TextEditingController(text: '9'),
  ];
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  int _activeIndex = 2;
  int _secondsRemaining = 54;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < 4; i++) {
      _focusNodes[i].addListener(() {
        if (_focusNodes[i].hasFocus && mounted) {
          setState(() => _activeIndex = i);
        }
      });
    }
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        t.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _formattedTime {
    final String mins = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final String secs = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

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
                    onTap: widget.onBack ?? () => Navigator.of(context).maybePop(),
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

                // Center OTP phone + shield vector illustration
                Positioned(
                  left: 0,
                  right: 0,
                  top: 88.0 * yScale,
                  child: Center(
                    child: CustomPaint(
                      size: Size(124.0 * scale, 108.0 * scale),
                      painter: _OtpIllustrationPainter(),
                    ),
                  ),
                ),

                // Title & Subtitle & Phone Number
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 214.0 * yScale,
                  child: Column(
                    children: [
                      Text(
                        'التحقق من الرمز',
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
                        'أدخل رمز التحقق المرسل إلى\nرقم الجوال',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF5E6B6E),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 11.0 * scale,
                          fontWeight: FontWeight.w500,
                          height: 1.42,
                        ),
                      ),
                      SizedBox(height: 4.0 * scale),
                      Text(
                        widget.phoneNumber,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoSans',
                          fontSize: 12.0 * scale,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6 * scale,
                        ),
                      ),
                    ],
                  ),
                ),

                // 4 OTP Digit Boxes
                Positioned(
                  left: 18.0 * scale,
                  right: 18.0 * scale,
                  top: 342.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(4, (i) {
                      final bool isActive = _activeIndex == i;
                      return Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.topCenter,
                        children: [
                          Container(
                            width: 54.0 * scale,
                            height: 50.0 * scale,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F6F7),
                              borderRadius:
                                  BorderRadius.circular(11.0 * scale),
                              border: Border.all(
                                color: isActive
                                    ? const Color(0xFF167F7A)
                                    : const Color(0xFFC9D3D7),
                                width: isActive ? 1.4 * scale : 1.0 * scale,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.03),
                                  blurRadius: 6.0 * scale,
                                  offset: Offset(0, 2.0 * scale),
                                ),
                              ],
                            ),
                            child: Center(
                              child: TextField(
                                controller: _controllers[i],
                                focusNode: _focusNodes[i],
                                textAlign: TextAlign.center,
                                keyboardType: TextInputType.number,
                                maxLength: 1,
                                onChanged: (val) {
                                  if (val.isNotEmpty && i < 3) {
                                    _focusNodes[i + 1].requestFocus();
                                  }
                                },
                                style: TextStyle(
                                  color: const Color(0xFF14191D),
                                  fontFamily: 'NotoSans',
                                  fontSize: 17.0 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                                decoration: const InputDecoration(
                                  counterText: '',
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                          ),
                          if (isActive)
                            Positioned(
                              top: -3.5 * scale,
                              child: Container(
                                width: 6.0 * scale,
                                height: 6.0 * scale,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF0F7464),
                                ),
                              ),
                            ),
                        ],
                      );
                    }),
                  ),
                ),

                // Countdown timer: "إعادة إرسال الرمز خلال 00:54"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 418.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          'إعادة إرسال الرمز خلال $_formattedTime',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF5E6B6E),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 10.0 * scale,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      SizedBox(width: 5.0 * scale),
                      Icon(
                        Icons.access_time,
                        color: const Color(0xFF5E6B6E),
                        size: 13.5 * scale,
                      ),
                    ],
                  ),
                ),

                // Primary CTA pill button: "تحقق"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 468.0 * yScale,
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
                        onTap: () {
                          final code =
                              _controllers.map((c) => c.text).join();
                          widget.onVerify?.call(code);
                        },
                        child: Center(
                          child: Text(
                            'تحقق',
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

                // Footer: "لم تستلم الرمز؟ إعادة الإرسال"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 534.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: GestureDetector(
                          onTap: () {
                            setState(() => _secondsRemaining = 54);
                            _startTimer();
                            widget.onResend?.call();
                          },
                          child: Text(
                            'إعادة الإرسال',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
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
                      SizedBox(width: 4.0 * scale),
                      Flexible(
                        child: Text(
                          'لم تستلم الرمز؟',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF5E6B6E),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 10.5 * scale,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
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

class _OtpIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 124.0;
    final double sy = size.height / 108.0;
    canvas.save();
    canvas.scale(sx, sy);

    // Pale mint cloud/circle backdrop
    final Paint mint = Paint()
      ..color = const Color(0xFFD3EFE6).withValues(alpha: 0.75);
    canvas.drawCircle(const Offset(32, 66), 24, mint);
    canvas.drawCircle(const Offset(78, 54), 34, mint);

    // Upright dark-teal smartphone body
    final RRect phoneBody = RRect.fromRectAndRadius(
      const Rect.fromLTWH(34, 8, 56, 92),
      const Radius.circular(10),
    );
    canvas.drawRRect(phoneBody, Paint()..color = const Color(0xFF0E6E6A));

    // Inner light screen
    final RRect screen = RRect.fromRectAndRadius(
      const Rect.fromLTWH(38.5, 16, 47, 74),
      const Radius.circular(6),
    );
    canvas.drawRRect(screen, Paint()..color = const Color(0xFFF3F7F6));

    // Top speaker notch
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(54, 11, 16, 2.5),
        const Radius.circular(1.2),
      ),
      Paint()..color = const Color(0xFF7BB8B4),
    );
    // Bottom home bar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(55, 93.5, 14, 2.2),
        const Radius.circular(1.1),
      ),
      Paint()..color = const Color(0xFF7BB8B4),
    );

    // "OTP" pill box inside phone screen
    final RRect otpBox = RRect.fromRectAndRadius(
      const Rect.fromLTWH(45, 34, 34, 17),
      const Radius.circular(4),
    );
    canvas.drawRRect(
      otpBox,
      Paint()
        ..color = const Color(0xFF0E6E6A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    final TextPainter otpText = TextPainter(
      text: const TextSpan(
        text: 'OTP',
        style: TextStyle(
          color: Color(0xFF0E6E6A),
          fontFamily: 'NotoSans',
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.6,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    otpText.paint(
      canvas,
      Offset(62 - otpText.width / 2, 42.5 - otpText.height / 2),
    );

    // Emerald green verification shield on bottom-right
    final Path shield = Path()
      ..moveTo(91, 56)
      ..lineTo(108, 62)
      ..lineTo(108, 76)
      ..quadraticBezierTo(108, 90, 91, 98)
      ..quadraticBezierTo(74, 90, 74, 76)
      ..lineTo(74, 62)
      ..close();

    canvas.drawPath(
      shield,
      Paint()
        ..color = const Color(0xFF118B56)
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      shield,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );

    // White checkmark inside shield
    final Path check = Path()
      ..moveTo(84, 77)
      ..lineTo(89, 82)
      ..lineTo(99, 71);
    canvas.drawPath(
      check,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.0
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
