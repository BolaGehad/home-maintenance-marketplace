import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/request_step_progress_bar.dart';

/// Screen 14: Create Maintenance Request - Step 3 ("موقع الخدمة")
///
/// Reconstructed from panel 6 of `media_1796103572483_65042b23.png`.
class CreateRequestStep3Screen extends StatelessWidget {
  const CreateRequestStep3Screen({
    super.key,
    this.onBack,
    this.onNext,
  });

  final VoidCallback? onBack;
  final VoidCallback? onNext;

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

                // Top Header
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 40.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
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
                      Flexible(
                        child: Text(
                          'إنشاء طلب صيانة (3 من 5)',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 12.2 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 5-Step Progress Indicator (Step 3 active)
                Positioned(
                  left: 28.0 * scale,
                  right: 28.0 * scale,
                  top: 76.0 * yScale,
                  child: RequestStepProgressBar(scale: scale, activeStep: 3),
                ),

                // Section Title & Subtitle
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 114.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'موقع الخدمة',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: const Color(0xFF14191D),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 14.0 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 8.0 * scale),
                          Icon(
                            Icons.location_on_outlined,
                            color: const Color(0xFFEF9F2B),
                            size: 22.0 * scale,
                          ),
                        ],
                      ),
                      SizedBox(height: 6.0 * scale),
                      Text(
                        'حدد موقع الخدمة ليصل إليك\nالفني بسهولة.',
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF5E6B6E),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.2 * scale,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                // Vector Street Map Preview with Center Pin & Recenter Button
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 192.0 * yScale,
                  height: 194.0 * scale,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFD0D8DC),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(13.0 * scale),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CustomPaint(painter: _VectorMapPainter()),
                          Center(
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 58.0 * scale,
                                  height: 58.0 * scale,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color(0xFF0F7464)
                                        .withValues(alpha: 0.16),
                                  ),
                                ),
                                Icon(
                                  Icons.location_on,
                                  color: const Color(0xFF0F7464),
                                  size: 32.0 * scale,
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            left: 10.0 * scale,
                            bottom: 10.0 * scale,
                            child: Container(
                              width: 30.0 * scale,
                              height: 30.0 * scale,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    blurRadius: 6.0 * scale,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.my_location,
                                color: const Color(0xFF1F4A4E),
                                size: 16.0 * scale,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Address Selector Card: "الرياض، حي الياسمين"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 398.0 * yScale,
                  height: 44.0 * scale,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6F8F9),
                      borderRadius: BorderRadius.circular(12.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFD0D8DC),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(
                          Icons.chevron_left,
                          color: const Color(0xFF1F4A4E),
                          size: 20.0 * scale,
                        ),
                        Text(
                          'الرياض، حي الياسمين',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 11.0 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Privacy Card: "خصوصية موقعك"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 454.0 * yScale,
                  height: 76.0 * scale,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.0 * scale,
                      vertical: 10.0 * scale,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE4F2EE),
                      borderRadius: BorderRadius.circular(12.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFC8DFD8),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Text(
                                  'خصوصية موقعك',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: const Color(0xFF0F7464),
                                    fontFamily: 'NotoKufiArabic',
                                    fontFamilyFallback: const ['NotoSans'],
                                    fontSize: 10.8 * scale,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              SizedBox(height: 3.0 * scale),
                              Flexible(
                                child: Text(
                                  'لن يتم مشاركة العنوان التفصيلي مع\nالفني قبل تأكيد الطلب.',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.right,
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: const Color(0xFF2E544C),
                                    fontFamily: 'NotoKufiArabic',
                                    fontFamilyFallback: const ['NotoSans'],
                                    fontSize: 9.0 * scale,
                                    fontWeight: FontWeight.w500,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10.0 * scale),
                        Icon(
                          Icons.lock_outline,
                          color: const Color(0xFF0F7464),
                          size: 20.0 * scale,
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom 2-button bar
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 568.0 * yScale,
                  child: StepBottomButtons(
                    scale: scale,
                    onPrevious: onBack ?? () => Navigator.of(context).maybePop(),
                    onNext: onNext,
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

class _VectorMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Light map base
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFE7EAE4),
    );

    // Subtle park blocks
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.62, size.height * 0.14, 52, 34),
        const Radius.circular(6),
      ),
      Paint()..color = const Color(0xFFD5E6D8),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.12, size.height * 0.56, 46, 36),
        const Radius.circular(6),
      ),
      Paint()..color = const Color(0xFFD5E6D8),
    );

    // Secondary roads
    final Paint minorRoad = Paint()
      ..color = Colors.white.withValues(alpha: 0.75)
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(0, size.height * 0.28),
      Offset(size.width, size.height * 0.44),
      minorRoad,
    );
    canvas.drawLine(
      Offset(size.width * 0.28, 0),
      Offset(size.width * 0.44, size.height),
      minorRoad,
    );
    canvas.drawLine(
      Offset(size.width * 0.72, 0),
      Offset(size.width * 0.58, size.height),
      minorRoad,
    );

    // Major diagonal avenue
    final Paint majorRoad = Paint()
      ..color = Colors.white
      ..strokeWidth = 8.0
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(0, size.height * 0.80),
      Offset(size.width, size.height * 0.22),
      majorRoad,
    );
    canvas.drawLine(
      Offset(size.width * 0.18, 0),
      Offset(size.width * 0.85, size.height),
      majorRoad,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
