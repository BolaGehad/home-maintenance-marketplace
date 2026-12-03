import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';
import '../../widgets/service_badge_icon.dart';

/// Provider P12: Calendar & Availability ("التقويم / التوفر")
class ProviderCalendarScreen extends StatefulWidget {
  const ProviderCalendarScreen({
    super.key,
    this.onBack,
  });

  final VoidCallback? onBack;

  @override
  State<ProviderCalendarScreen> createState() => _ProviderCalendarScreenState();
}

class _ProviderCalendarScreenState extends State<ProviderCalendarScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  int _selectedDay = 14;

  static const List<String> _weekdays = [
    'سبت',
    'جمعة',
    'خميس',
    'أربعاء',
    'ثلاثاء',
    'اثنين',
    'أحد',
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
                        onTap: widget.onBack ??
                            () => Navigator.of(context).maybePop(),
                        behavior: HitTestBehavior.opaque,
                        child: Icon(
                          Icons.arrow_back,
                          color: const Color(0xFF1F4A4E),
                          size: 20.0 * scale,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          'التقويم / التوفر',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 15.0 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(width: 20.0 * scale),
                    ],
                  ),
                ),

                // Month Switcher
                Positioned(
                  left: 24.0 * scale,
                  right: 24.0 * scale,
                  top: 82.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        Icons.chevron_left,
                        color: const Color(0xFF1F4A4E),
                        size: 20.0 * scale,
                      ),
                      Text(
                        'يناير 2026',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 13.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: const Color(0xFF1F4A4E),
                        size: 20.0 * scale,
                      ),
                    ],
                  ),
                ),

                // Calendar Grid
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 120.0 * yScale,
                  child: Column(
                    children: [
                      Row(
                        children: _weekdays
                            .map(
                              (d) => Expanded(
                                child: Text(
                                  d,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: const Color(0xFF5E6B6E),
                                    fontFamily: 'NotoKufiArabic',
                                    fontFamilyFallback: const ['NotoSans'],
                                    fontSize: 8.5 * scale,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      SizedBox(height: 8.0 * scale),
                      ...List.generate(5, (row) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 6.0 * scale),
                          child: Row(
                            children: List.generate(7, (col) {
                              final int day = row * 7 + (7 - col) - 3;
                              if (day < 1 || day > 31) {
                                return const Expanded(child: SizedBox());
                              }
                              final bool selected = day == _selectedDay;
                              return Expanded(
                                child: GestureDetector(
                                  onTap: () =>
                                      setState(() => _selectedDay = day),
                                  child: Container(
                                    height: 28.0 * scale,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selected
                                          ? const Color(0xFF0F7464)
                                          : Colors.transparent,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      '$day',
                                      style: TextStyle(
                                        color: selected
                                            ? Colors.white
                                            : const Color(0xFF14191D),
                                        fontFamily: 'NotoSans',
                                        fontSize: 11.0 * scale,
                                        fontWeight: selected
                                            ? FontWeight.w700
                                            : FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        );
                      }),
                    ],
                  ),
                ),

                // Today's Appointments
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 344.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'مواعيدي لليوم ($_selectedDay يناير)',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 12.2 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 10.0 * scale),
                      _AppointmentCard(
                        scale: scale,
                        time: '10:00 ص',
                        title: 'صيانة مكيف',
                        location: 'حي الياسمين',
                        icon: ServiceBadgeType.tools,
                      ),
                      SizedBox(height: 10.0 * scale),
                      _AppointmentCard(
                        scale: scale,
                        time: '03:00 م',
                        title: 'إصلاح كهرباء',
                        location: 'حي الروضة',
                        icon: ServiceBadgeType.electricity,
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

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard({
    required this.scale,
    required this.time,
    required this.title,
    required this.location,
    required this.icon,
  });

  final double scale;
  final String time;
  final String title;
  final String location;
  final ServiceBadgeType icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.0 * scale),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FA),
        borderRadius: BorderRadius.circular(14.0 * scale),
        border: Border.all(
          color: const Color(0xFFDCE3E5),
          width: 1.0 * scale,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            time,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: const Color(0xFF1F4A4E),
              fontFamily: 'NotoKufiArabic',
              fontFamilyFallback: const ['NotoSans'],
              fontSize: 10.5 * scale,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(width: 8.0 * scale),
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 11.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF5E6B6E),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 9.5 * scale,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10.0 * scale),
                ServiceGlyphIcon(type: icon, size: 24.0 * scale),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
