import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/request_step_progress_bar.dart';

/// Screen 15: Create Maintenance Request - Step 4 ("الوقت المفضل")
///
/// Reconstructed from panel 7 of `media_1796103572483_65042b23.png`.
class CreateRequestStep4Screen extends StatefulWidget {
  const CreateRequestStep4Screen({
    super.key,
    this.onBack,
    this.onNext,
  });

  final VoidCallback? onBack;
  final VoidCallback? onNext;

  @override
  State<CreateRequestStep4Screen> createState() =>
      _CreateRequestStep4ScreenState();
}

class _CreateRequestStep4ScreenState extends State<CreateRequestStep4Screen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  int _selectedDay = 2; // 0: Wed 29, 1: Tomorrow 28, 2: Today 27 (rightmost)
  int _selectedSlot = 2; // 0: Morning, 1: Afternoon, 2: Evening

  static const List<({String title, String date})> _days = [
    (title: 'الأربعاء', date: '29 يناير'),
    (title: 'غدًا', date: '28 يناير'),
    (title: 'اليوم', date: '27 يناير'),
  ];

  static const List<String> _slots = [
    'صباحًا (8:00 - 2:00)',
    'ظهرًا (2:00 - 4:00)',
    'مساءً (4:00 - 8:00)',
  ];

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
                          'إنشاء طلب صيانة (4 من 5)',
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

                // 5-Step Progress Indicator (Step 4 active)
                Positioned(
                  left: 28.0 * scale,
                  right: 28.0 * scale,
                  top: 76.0 * yScale,
                  child: RequestStepProgressBar(scale: scale, activeStep: 4),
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
                            'الوقت المفضل',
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
                            Icons.calendar_month_outlined,
                            color: const Color(0xFFEF9F2B),
                            size: 22.0 * scale,
                          ),
                        ],
                      ),
                      SizedBox(height: 6.0 * scale),
                      Text(
                        'اختر الموعد المناسب لتنفيذ الخدمة.',
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF5E6B6E),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.2 * scale,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                // "اختر اليوم" + 3 Day Cards
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 184.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'اختر اليوم',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: const Color(0xFF14191D),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 11.2 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 6.0 * scale),
                          Icon(
                            Icons.date_range_outlined,
                            color: const Color(0xFF1F4A4E),
                            size: 16.0 * scale,
                          ),
                        ],
                      ),
                      SizedBox(height: 10.0 * scale),
                      SizedBox(
                        height: 82.0 * scale,
                        child: Row(
                          children: List.generate(_days.length, (i) {
                            final day = _days[i];
                            final bool selected = _selectedDay == i;
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  left: i == 0 ? 0 : 8.0 * scale,
                                ),
                                child: GestureDetector(
                                  onTap: () => setState(() => _selectedDay = i),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: selected
                                          ? const Color(0xFFE1F2EC)
                                          : const Color(0xFFF6F8F9),
                                      borderRadius:
                                          BorderRadius.circular(12.0 * scale),
                                      border: Border.all(
                                        color: selected
                                            ? const Color(0xFF167F7A)
                                            : const Color(0xFFD0D8DC),
                                        width:
                                            selected ? 1.5 * scale : 1.0 * scale,
                                      ),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          day.title,
                                          textDirection: TextDirection.rtl,
                                          style: TextStyle(
                                            color: selected
                                                ? const Color(0xFF0F7464)
                                                : const Color(0xFF14191D),
                                            fontFamily: 'NotoKufiArabic',
                                            fontFamilyFallback: const [
                                              'NotoSans'
                                            ],
                                            fontSize: 11.0 * scale,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        SizedBox(height: 3.0 * scale),
                                        Text(
                                          day.date,
                                          textDirection: TextDirection.rtl,
                                          style: TextStyle(
                                            color: const Color(0xFF5E6B6E),
                                            fontFamily: 'NotoKufiArabic',
                                            fontFamilyFallback: const [
                                              'NotoSans'
                                            ],
                                            fontSize: 9.8 * scale,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        if (selected) ...[
                                          SizedBox(height: 3.0 * scale),
                                          Icon(
                                            Icons.check,
                                            color: const Color(0xFF0F7464),
                                            size: 13.0 * scale,
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),

                // "اختر الفترة الزمنية" + 3 Time Slot Radio Cards
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 316.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'اختر الفترة الزمنية',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: const Color(0xFF14191D),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 11.2 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 6.0 * scale),
                          Icon(
                            Icons.access_time,
                            color: const Color(0xFF1F4A4E),
                            size: 16.0 * scale,
                          ),
                        ],
                      ),
                      SizedBox(height: 10.0 * scale),
                      ...List.generate(_slots.length, (i) {
                        final bool selected = _selectedSlot == i;
                        return Padding(
                          padding: EdgeInsets.only(bottom: 10.0 * scale),
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedSlot = i),
                            child: Container(
                              height: 44.0 * scale,
                              padding: EdgeInsets.symmetric(
                                horizontal: 14.0 * scale,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? const Color(0xFFE1F2EC)
                                    : const Color(0xFFF6F8F9),
                                borderRadius:
                                    BorderRadius.circular(12.0 * scale),
                                border: Border.all(
                                  color: selected
                                      ? const Color(0xFF167F7A)
                                      : const Color(0xFFD0D8DC),
                                  width:
                                      selected ? 1.4 * scale : 1.0 * scale,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: 18.0 * scale,
                                    height: 18.0 * scale,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selected
                                          ? const Color(0xFF0F7464)
                                          : Colors.transparent,
                                      border: Border.all(
                                        color: selected
                                            ? const Color(0xFF0F7464)
                                            : const Color(0xFFB0BAC0),
                                        width: 1.4 * scale,
                                      ),
                                    ),
                                    child: selected
                                        ? Center(
                                            child: Container(
                                              width: 6.5 * scale,
                                              height: 6.5 * scale,
                                              decoration: const BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Colors.white,
                                              ),
                                            ),
                                          )
                                        : null,
                                  ),
                                  SizedBox(width: 8.0 * scale),
                                  Flexible(
                                    child: Text(
                                      _slots[i],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        color: const Color(0xFF14191D),
                                        fontFamily: 'NotoKufiArabic',
                                        fontFamilyFallback: const ['NotoSans'],
                                      fontSize: 10.8 * scale,
                                      fontWeight: selected
                                          ? FontWeight.w700
                                          : FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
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
