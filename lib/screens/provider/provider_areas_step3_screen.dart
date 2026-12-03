import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P3: Service Areas ("مناطق الخدمة")
class ProviderAreasStep3Screen extends StatefulWidget {
  const ProviderAreasStep3Screen({
    super.key,
    this.onBack,
    this.onNext,
  });

  final VoidCallback? onBack;
  final VoidCallback? onNext;

  @override
  State<ProviderAreasStep3Screen> createState() =>
      _ProviderAreasStep3ScreenState();
}

class _ProviderAreasStep3ScreenState extends State<ProviderAreasStep3Screen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  final List<String> _areas = ['الرياض', 'الخرج', 'الدرعية'];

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
                        'مناطق الخدمة',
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

                // Generated Isometric Map Hero Illustration
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 78.0 * yScale,
                  height: 210.0 * yScale,
                  child: Center(
                    child: Image.asset(
                      'assets/images/provider_areas_map.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // Work Scope Section
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 306.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Center(
                        child: Text(
                          'اختر نطاق عملك',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 12.5 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(height: 12.0 * scale),
                      ..._areas.map(
                        (area) => Padding(
                          padding: EdgeInsets.only(bottom: 8.0 * scale),
                          child: Container(
                            height: 38.0 * scale,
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  color: const Color(0xFF0F7464),
                                  size: 16.5 * scale,
                                ),
                                Text(
                                  area,
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: const Color(0xFF14191D),
                                    fontFamily: 'NotoKufiArabic',
                                    fontFamilyFallback: const ['NotoSans'],
                                    fontSize: 10.8 * scale,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 4.0 * scale),
                      SizedBox(
                        width: double.infinity,
                        height: 38.0 * scale,
                        child: OutlinedButton(
                          onPressed: () {
                            setState(() {
                              if (!_areas.contains('جدة')) {
                                _areas.add('جدة');
                              }
                            });
                          },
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
                            '+ إضافة منطقة أخرى',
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
