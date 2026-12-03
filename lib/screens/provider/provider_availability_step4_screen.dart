import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P4: Availability Schedule ("أوقات التوفر")
class ProviderAvailabilityStep4Screen extends StatefulWidget {
  const ProviderAvailabilityStep4Screen({
    super.key,
    this.onBack,
    this.onNext,
  });

  final VoidCallback? onBack;
  final VoidCallback? onNext;

  @override
  State<ProviderAvailabilityStep4Screen> createState() =>
      _ProviderAvailabilityStep4ScreenState();
}

class _ProviderAvailabilityStep4ScreenState
    extends State<ProviderAvailabilityStep4Screen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  final Set<int> _enabledDays = {0, 1, 2, 4};

  static const List<String> _days = [
    'الأحد',
    'الاثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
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
                      Text(
                        'أوقات التوفر',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 15.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 20.0 * scale),
                    ],
                  ),
                ),

                // Generated Calendar + Clock Illustration
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 74.0 * yScale,
                  height: 120.0 * yScale,
                  child: Center(
                    child: Image.asset(
                      'assets/images/provider_availability_calendar.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 202.0 * yScale,
                  child: Center(
                    child: Text(
                      'حدد أيام وساعات عملك',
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
                ),

                // Days List
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 234.0 * yScale,
                  child: Column(
                    children: [
                      ...List.generate(_days.length, (i) {
                        final bool active = _enabledDays.contains(i);
                        return Padding(
                          padding: EdgeInsets.only(bottom: 8.0 * scale),
                          child: GestureDetector(
                            onTap: () => setState(() {
                              if (active) {
                                _enabledDays.remove(i);
                              } else {
                                _enabledDays.add(i);
                              }
                            }),
                            child: Container(
                              height: 40.0 * scale,
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.0 * scale,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF6F8F9),
                                borderRadius:
                                    BorderRadius.circular(10.0 * scale),
                                border: Border.all(
                                  color: const Color(0xFFD0D8DC),
                                  width: 1.0 * scale,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    active ? '09:00 - 18:00' : 'غير متاح',
                                    style: TextStyle(
                                      color: active
                                          ? const Color(0xFF14191D)
                                          : const Color(0xFF8B969A),
                                      fontFamily: 'NotoSans',
                                      fontSize: 10.2 * scale,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: 8.0 * scale),
                                  Flexible(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            _days[i],
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            textDirection: TextDirection.rtl,
                                            style: TextStyle(
                                              color: const Color(0xFF14191D),
                                              fontFamily: 'NotoKufiArabic',
                                              fontFamilyFallback: const [
                                                'NotoSans'
                                              ],
                                              fontSize: 10.8 * scale,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      SizedBox(width: 10.0 * scale),
                                      Container(
                                        width: 19.0 * scale,
                                        height: 19.0 * scale,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            5.0 * scale,
                                          ),
                                          color: active
                                              ? const Color(0xFF0F7464)
                                              : Colors.transparent,
                                          border: active
                                              ? null
                                              : Border.all(
                                                  color:
                                                      const Color(0xFFB0BAC0),
                                                  width: 1.3 * scale,
                                                ),
                                        ),
                                        child: active
                                            ? Icon(
                                                Icons.check,
                                                color: Colors.white,
                                                size: 13.0 * scale,
                                              )
                                            : null,
                                      ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      SizedBox(height: 6.0 * scale),
                      SizedBox(
                        width: double.infinity,
                        height: 38.0 * scale,
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            backgroundColor: const Color(0xFFF6F8F9),
                            side: BorderSide(
                              color: const Color(0xFFD0D8DC),
                              width: 1.0 * scale,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0 * scale),
                            ),
                          ),
                          child: Text(
                            '+ تخصيص فترات إضافية',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: const Color(0xFF1F4A4E),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 10.5 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // CTA: "التالي"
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
                        onTap: widget.onNext,
                        child: Center(
                          child: Text(
                            'التالي',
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
              ],
            ),
          );
        },
      ),
    );
  }
}
