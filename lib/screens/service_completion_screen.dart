import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 25: Service Completion Summary ("ملخص إتمام الخدمة")
class ServiceCompletionScreen extends StatelessWidget {
  const ServiceCompletionScreen({
    super.key,
    this.onBack,
    this.onRateService,
    this.onViewInvoice,
  });

  final VoidCallback? onBack;
  final VoidCallback? onRateService;
  final VoidCallback? onViewInvoice;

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
                      Flexible(
                        child: Text(
                          'ملخص إتمام الخدمة',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 14.5 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Checkmark & Title
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 84.0 * yScale,
                  child: Column(
                    children: [
                      Container(
                        width: 52.0 * scale,
                        height: 52.0 * scale,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF118B56),
                        ),
                        child: Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 32.0 * scale,
                        ),
                      ),
                      SizedBox(height: 12.0 * scale),
                      Text(
                        'تم إتمام الخدمة بنجاح',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 15.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                // Execution Details Card
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 196.0 * yScale,
                  child: Container(
                    padding: EdgeInsets.all(14.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F9FA),
                      borderRadius: BorderRadius.circular(14.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFDCE3E5),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'تفاصيل التنفيذ',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 12.0 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 12.0 * scale),
                        _SummaryRow(
                          scale: scale,
                          label: 'الخدمة:',
                          value: 'صيانة سباكة (تسريب مياه)',
                        ),
                        SizedBox(height: 10.0 * scale),
                        _SummaryRow(
                          scale: scale,
                          label: 'تاريخ التنفيذ:',
                          value: '11 يناير 2025',
                        ),
                        SizedBox(height: 10.0 * scale),
                        _SummaryRow(
                          scale: scale,
                          label: 'المدة الفعلية:',
                          value: '3 ساعات',
                        ),
                        SizedBox(height: 10.0 * scale),
                        _SummaryRow(
                          scale: scale,
                          label: 'التكلفة النهائية:',
                          value: '600 ج.م',
                          highlight: true,
                        ),
                      ],
                    ),
                  ),
                ),

                // Guarantee Pill
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 400.0 * yScale,
                  height: 36.0 * scale,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFDEF1E8),
                      borderRadius: BorderRadius.circular(10.0 * scale),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'تشمل ضمان الخدمة لمدة 3 أشهر',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: const Color(0xFF0F7464),
                        fontFamily: 'NotoKufiArabic',
                        fontFamilyFallback: const ['NotoSans'],
                        fontSize: 10.5 * scale,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                // Primary CTA: "★ الانتقال للتقييم"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 454.0 * yScale,
                  height: 44.0 * scale,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22.0 * scale),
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
                        borderRadius: BorderRadius.circular(22.0 * scale),
                        onTap: onRateService,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'الانتقال للتقييم',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 12.5 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(width: 6.0 * scale),
                              Icon(
                                Icons.star,
                                color: Colors.white,
                                size: 16.0 * scale,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Secondary Outlined CTA: "عرض الفاتورة"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 510.0 * yScale,
                  height: 42.0 * scale,
                  child: OutlinedButton(
                    onPressed: onViewInvoice,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color(0xFFF6F8F9),
                      side: BorderSide(
                        color: const Color(0xFFC5CFD3),
                        width: 1.0 * scale,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(21.0 * scale),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'عرض الفاتورة',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 12.0 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 6.0 * scale),
                        Icon(
                          Icons.receipt_outlined,
                          color: const Color(0xFF1F4A4E),
                          size: 16.0 * scale,
                        ),
                      ],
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

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.scale,
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final double scale;
  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color:
                  highlight ? const Color(0xFF0F7464) : const Color(0xFF14191D),
              fontFamily: 'NotoKufiArabic',
              fontFamilyFallback: const ['NotoSans'],
              fontSize: highlight ? 12.0 * scale : 10.2 * scale,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(width: 8.0 * scale),
        Text(
          label,
          textDirection: TextDirection.rtl,
          style: TextStyle(
            color: const Color(0xFF5E6B6E),
            fontFamily: 'NotoKufiArabic',
            fontFamilyFallback: const ['NotoSans'],
            fontSize: 10.2 * scale,
          ),
        ),
      ],
    );
  }
}
