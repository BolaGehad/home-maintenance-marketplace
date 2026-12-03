import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 23: Reschedule Request ("طلب إعادة جدولة")
class RescheduleScreen extends StatelessWidget {
  const RescheduleScreen({
    super.key,
    this.onBack,
    this.onSubmit,
  });

  final VoidCallback? onBack;
  final VoidCallback? onSubmit;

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
                        'طلب إعادة جدولة',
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

                // Calendar + swap badge icon
                Positioned(
                  left: 0,
                  right: 0,
                  top: 90.0 * yScale,
                  child: Column(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Icon(
                            Icons.calendar_month,
                            color: const Color(0xFF0F7464),
                            size: 56.0 * scale,
                          ),
                          Positioned(
                            right: -4.0 * scale,
                            bottom: -2.0 * scale,
                            child: Container(
                              width: 24.0 * scale,
                              height: 24.0 * scale,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFEF9F2B),
                              ),
                              child: Icon(
                                Icons.sync,
                                color: Colors.white,
                                size: 14.0 * scale,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 14.0 * scale),
                      Text(
                        'اختر موعدًا جديدًا لتنفيذ الخدمة',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 12.2 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                // Date Card
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 214.0 * yScale,
                  child: _PickerCard(
                    scale: scale,
                    icon: Icons.calendar_today_outlined,
                    label: 'التاريخ الجديد',
                    value: 'الأحد، 14 يناير 2025',
                  ),
                ),

                // Time Card
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 284.0 * yScale,
                  child: _PickerCard(
                    scale: scale,
                    icon: Icons.access_time,
                    label: 'الوقت',
                    value: 'من 3:00 م إلى 5:00 م',
                  ),
                ),

                // Reason Box
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 356.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'سبب إعادة الجدولة (اختياري)',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF4B595C),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.2 * scale,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6.0 * scale),
                      Container(
                        height: 86.0 * scale,
                        padding: EdgeInsets.all(10.0 * scale),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F8F9),
                          borderRadius: BorderRadius.circular(12.0 * scale),
                          border: Border.all(
                            color: const Color(0xFFD0D8DC),
                            width: 1.0 * scale,
                          ),
                        ),
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: TextField(
                            maxLines: null,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              hintText: 'ظروف طارئة',
                              hintStyle: TextStyle(
                                color: const Color(0xFF5E6B6E),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 10.5 * scale,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Submit CTA
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 562.0 * yScale,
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
                        onTap: onSubmit,
                        child: Center(
                          child: Text(
                            'إرسال طلب الجدولة',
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

class _PickerCard extends StatelessWidget {
  const _PickerCard({
    required this.scale,
    required this.icon,
    required this.label,
    required this.value,
  });

  final double scale;
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54.0 * scale,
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
          Icon(icon, color: const Color(0xFF1F4A4E), size: 19.0 * scale),
          SizedBox(width: 8.0 * scale),
          Flexible(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: const Color(0xFF5E6B6E),
                    fontFamily: 'NotoKufiArabic',
                    fontFamilyFallback: const ['NotoSans'],
                    fontSize: 9.0 * scale,
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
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
        ],
      ),
    );
  }
}
