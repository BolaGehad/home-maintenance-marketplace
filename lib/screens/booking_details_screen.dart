import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 21: Booking Details with Status Timeline ("تفاصيل الحجز")
class BookingDetailsScreen extends StatelessWidget {
  const BookingDetailsScreen({
    super.key,
    this.onBack,
    this.onOpenOffer,
    this.onReschedule,
    this.onCancel,
  });

  final VoidCallback? onBack;
  final VoidCallback? onOpenOffer;
  final VoidCallback? onReschedule;
  final VoidCallback? onCancel;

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

                // Header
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
                        child: Icon(
                          Icons.arrow_back,
                          color: const Color(0xFF1F4A4E),
                          size: 20.0 * scale,
                        ),
                      ),
                      Text(
                        'تفاصيل الحجز',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 15.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                // Top Booking Card
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 78.0 * yScale,
                  child: Container(
                    padding: EdgeInsets.all(12.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F9FA),
                      borderRadius: BorderRadius.circular(14.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFDCE3E5),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.0 * scale,
                                vertical: 3.0 * scale,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFDF2DA),
                                borderRadius:
                                    BorderRadius.circular(10.0 * scale),
                              ),
                              child: Text(
                                'قيد التنفيذ',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFFB4690E),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 8.8 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.0 * scale),
                            Flexible(
                              child: Text(
                                'رقم الحجز: #HM-45871',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF14191D),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.2 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8.0 * scale),
                        Text(
                          'الخدمة: صيانة سباكة (تسريب مياه)',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF3E4A4D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 9.8 * scale,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 10.0 * scale),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'م/ أحمد السيد',
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: const Color(0xFF14191D),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 11.2 * scale,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 8.0 * scale),
                            CircleAvatar(
                              radius: 15.0 * scale,
                              backgroundColor: const Color(0xFFE1E7EA),
                              backgroundImage: const AssetImage(
                                'assets/images/handyman_reconstructed.png',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Order Status Timeline
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 226.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'حالة الطلب',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 13.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 12.0 * scale),
                      _TimelineStep(
                        scale: scale,
                        title: 'تم إنشاء الطلب',
                        time: '10 يناير - 10:26 ص',
                        state: _TimelineState.done,
                      ),
                      _TimelineStep(
                        scale: scale,
                        title: 'تم قبول العرض',
                        time: '10 يناير - 10:37 ص',
                        state: _TimelineState.done,
                      ),
                      _TimelineStep(
                        scale: scale,
                        title: 'تم تحديد الموعد',
                        time: '11 يناير - 3:00 م',
                        state: _TimelineState.done,
                      ),
                      _TimelineStep(
                        scale: scale,
                        title: 'جارٍ تنفيذ الخدمة',
                        time: '11 يناير - الآن',
                        state: _TimelineState.current,
                      ),
                      _TimelineStep(
                        scale: scale,
                        title: 'اكتمال الخدمة',
                        time: null,
                        state: _TimelineState.pending,
                        isLast: true,
                      ),
                    ],
                  ),
                ),

                // Quick action links at bottom to navigate to Screens 22, 23, 24
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  bottom: 18.0 * yScale,
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onCancel,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFFDC2626),
                            side: const BorderSide(color: Color(0xFFDC2626)),
                            padding: EdgeInsets.symmetric(vertical: 8 * scale),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10 * scale),
                            ),
                          ),
                          child: Text(
                            'إلغاء',
                            style: TextStyle(
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 9.8 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8 * scale),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onReschedule,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF0F7464),
                            side: const BorderSide(color: Color(0xFF0F7464)),
                            padding: EdgeInsets.symmetric(vertical: 8 * scale),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10 * scale),
                            ),
                          ),
                          child: Text(
                            'إعادة جدولة',
                            style: TextStyle(
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 9.8 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8 * scale),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: onOpenOffer,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0F7464),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 8 * scale),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10 * scale),
                            ),
                          ),
                          child: Text(
                            'العرض النهائي',
                            style: TextStyle(
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 9.5 * scale,
                              fontWeight: FontWeight.w700,
                            ),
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

enum _TimelineState { done, current, pending }

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.scale,
    required this.title,
    required this.time,
    required this.state,
    this.isLast = false,
  });

  final double scale;
  final String title;
  final String? time;
  final _TimelineState state;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final Color dotColor = switch (state) {
      _TimelineState.done => const Color(0xFF0F7464),
      _TimelineState.current => const Color(0xFFEF9F2B),
      _TimelineState.pending => const Color(0xFFC5CFD3),
    };

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              title,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: state == _TimelineState.current
                    ? const Color(0xFFB4690E)
                    : state == _TimelineState.pending
                        ? const Color(0xFF7D898D)
                        : const Color(0xFF14191D),
                fontFamily: 'NotoKufiArabic',
                fontFamilyFallback: const ['NotoSans'],
                fontSize: 10.5 * scale,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (time != null)
              Text(
                time!,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: const Color(0xFF5E6B6E),
                  fontFamily: 'NotoKufiArabic',
                  fontFamilyFallback: const ['NotoSans'],
                  fontSize: 8.8 * scale,
                ),
              ),
          ],
        ),
        SizedBox(width: 10.0 * scale),
        Column(
          children: [
            Container(
              width: 18.0 * scale,
              height: 18.0 * scale,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: state == _TimelineState.pending
                    ? Colors.transparent
                    : dotColor,
                border: state == _TimelineState.pending
                    ? Border.all(color: dotColor, width: 1.5 * scale)
                    : null,
              ),
              child: state == _TimelineState.done
                  ? Icon(Icons.check, color: Colors.white, size: 11.5 * scale)
                  : state == _TimelineState.current
                      ? Center(
                          child: Container(
                            width: 6.0 * scale,
                            height: 6.0 * scale,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                          ),
                        )
                      : null,
            ),
            if (!isLast)
              Container(
                width: 1.6 * scale,
                height: 28.0 * scale,
                color: state == _TimelineState.done
                    ? const Color(0xFF0F7464)
                    : const Color(0xFFD0D8DC),
              ),
          ],
        ),
      ],
    );
  }
}
