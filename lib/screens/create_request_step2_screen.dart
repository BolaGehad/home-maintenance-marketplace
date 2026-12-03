import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/request_step_progress_bar.dart';

/// Screen 13: Create Maintenance Request - Step 2 ("إرفاق صور للمشكلة")
///
/// Reconstructed from panel 5 of `media_1796103572483_65042b23.png`.
class CreateRequestStep2Screen extends StatefulWidget {
  const CreateRequestStep2Screen({
    super.key,
    this.onBack,
    this.onNext,
  });

  final VoidCallback? onBack;
  final VoidCallback? onNext;

  @override
  State<CreateRequestStep2Screen> createState() =>
      _CreateRequestStep2ScreenState();
}

class _CreateRequestStep2ScreenState extends State<CreateRequestStep2Screen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  int _photoCount = 2;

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

                // Top Header: Back arrow (left) + Title (right)
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 40.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: widget.onBack ??
                            () => Navigator.of(context).maybePop(),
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
                          'إنشاء طلب صيانة (2 من 5)',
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

                // 5-Step Progress Indicator (Step 2 active)
                Positioned(
                  left: 28.0 * scale,
                  right: 28.0 * scale,
                  top: 76.0 * yScale,
                  child: RequestStepProgressBar(scale: scale, activeStep: 2),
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
                          Flexible(
                            child: Text(
                              'إرفاق صور للمشكلة',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: const Color(0xFF14191D),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 14.0 * scale,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.0 * scale),
                          Icon(
                            Icons.add_photo_alternate_outlined,
                            color: const Color(0xFFEF9F2B),
                            size: 22.0 * scale,
                          ),
                        ],
                      ),
                      SizedBox(height: 6.0 * scale),
                      Text(
                        'أضف صورًا توضح المشكلة لتقييم\nأدق وأسرع من الفني.',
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

                // 2 Attached Photo Thumbnails
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 196.0 * yScale,
                  height: 112.0 * scale,
                  child: Row(
                    children: [
                      if (_photoCount >= 2)
                        Expanded(
                          child: _PhotoThumbCard(
                            scale: scale,
                            flip: true,
                            onRemove: () =>
                                setState(() => _photoCount = _photoCount - 1),
                          ),
                        )
                      else
                        const Spacer(),
                      SizedBox(width: 10.0 * scale),
                      if (_photoCount >= 1)
                        Expanded(
                          child: _PhotoThumbCard(
                            scale: scale,
                            flip: false,
                            onRemove: () =>
                                setState(() => _photoCount = _photoCount - 1),
                          ),
                        )
                      else
                        const Spacer(),
                    ],
                  ),
                ),

                // Dashed Upload Box: "إضافة صور (حتى 5 صور)"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 322.0 * yScale,
                  height: 76.0 * scale,
                  child: GestureDetector(
                    onTap: () {
                      if (_photoCount < 2) setState(() => _photoCount++);
                    },
                    child: CustomPaint(
                      painter: _DashedRectPainter(
                        color: const Color(0xFF9BB4B0),
                        radius: 12.0 * scale,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F8F9).withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(12.0 * scale),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_a_photo_outlined,
                              color: const Color(0xFF0F7464),
                              size: 22.0 * scale,
                            ),
                            SizedBox(height: 5.0 * scale),
                            Text(
                              'إضافة صور',
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: const Color(0xFF14191D),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 10.5 * scale,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '(حتى 5 صور)',
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: const Color(0xFF5E6B6E),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 9.0 * scale,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Green Status Card: "جودة الصور: جيدة"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 412.0 * yScale,
                  height: 56.0 * scale,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDEF1E8),
                      borderRadius: BorderRadius.circular(12.0 * scale),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'جودة الصور: جيدة',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF0F7464),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.5 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 2.0 * scale),
                              Text(
                                'الصور واضحة ومناسبة للتقييم.',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF28554A),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 9.0 * scale,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10.0 * scale),
                        Container(
                          width: 22.0 * scale,
                          height: 22.0 * scale,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF118B56),
                          ),
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 14.0 * scale,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // AI Assistant Card
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 480.0 * yScale,
                  height: 62.0 * scale,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF7F4),
                      borderRadius: BorderRadius.circular(12.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFC8DFD8),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'مساعد الذكاء الاصطناعي',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF0F7464),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.5 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 2.0 * scale),
                              Text(
                                'تحقق من جودة الصور واقترح صورًا أفضل إن لزم.',
                                textDirection: TextDirection.rtl,
                                maxLines: 2,
                                style: TextStyle(
                                  color: const Color(0xFF4B595C),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 8.4 * scale,
                                  fontWeight: FontWeight.w500,
                                  height: 1.25,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10.0 * scale),
                        Icon(
                          Icons.smart_toy_outlined,
                          color: const Color(0xFF0F7464),
                          size: 28.0 * scale,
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
                    onPrevious: widget.onBack ??
                        () => Navigator.of(context).maybePop(),
                    onNext: widget.onNext,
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

class _PhotoThumbCard extends StatelessWidget {
  const _PhotoThumbCard({
    required this.scale,
    required this.flip,
    required this.onRemove,
  });

  final double scale;
  final bool flip;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE3E7E9),
        borderRadius: BorderRadius.circular(12.0 * scale),
        border: Border.all(
          color: const Color(0xFFD0D8DC),
          width: 1.0 * scale,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(11.0 * scale),
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.diagonal3Values(flip ? -1.0 : 1.0, 1.0, 1.0),
              child: Image.asset(
                'assets/images/ac_hero_reconstructed.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 6.0 * scale,
            top: 6.0 * scale,
            child: GestureDetector(
              onTap: onRemove,
              child: Container(
                width: 20.0 * scale,
                height: 20.0 * scale,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black.withValues(alpha: 0.65),
                ),
                child: Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 13.0 * scale,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedRectPainter extends CustomPainter {
  const _DashedRectPainter({
    required this.color,
    required this.radius,
  });

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;

    final RRect rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final Path path = Path()..addRRect(rrect);
    for (final metric in path.computeMetrics()) {
      double dist = 0.0;
      const double dash = 6.0;
      const double gap = 4.0;
      while (dist < metric.length) {
        final double next = (dist + dash).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(dist, next), paint);
        dist += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRectPainter oldDelegate) => false;
}
