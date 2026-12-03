import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 22: Approve Final Offer ("الموافقة على العرض النهائي")
class ApproveOfferScreen extends StatelessWidget {
  const ApproveOfferScreen({
    super.key,
    this.onBack,
    this.onApprove,
    this.onReject,
  });

  final VoidCallback? onBack;
  final VoidCallback? onApprove;
  final VoidCallback? onReject;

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
                          'الموافقة على العرض النهائي',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 13.5 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Offer Icon + Title
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 86.0 * yScale,
                  child: Column(
                    children: [
                      Container(
                        width: 48.0 * scale,
                        height: 48.0 * scale,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFDDF2EC),
                        ),
                        child: Icon(
                          Icons.receipt_long_outlined,
                          color: const Color(0xFF0F7464),
                          size: 26.0 * scale,
                        ),
                      ),
                      SizedBox(height: 10.0 * scale),
                      Text(
                        'العرض النهائي من\nم/ أحمد السيد',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 14.5 * scale,
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),

                // Offer Details Card
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 214.0 * yScale,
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
                          'تفاصيل العرض',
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
                        _PriceRow(
                          scale: scale,
                          label: 'الخدمة:',
                          value: 'صيانة تسريب مياه',
                        ),
                        SizedBox(height: 8.0 * scale),
                        _PriceRow(
                          scale: scale,
                          label: 'التكلفة:',
                          value: '550 ج.م',
                        ),
                        SizedBox(height: 8.0 * scale),
                        _PriceRow(
                          scale: scale,
                          label: 'رسوم التنقل:',
                          value: '50 ج.م',
                        ),
                        SizedBox(height: 10.0 * scale),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        SizedBox(height: 10.0 * scale),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.0 * scale,
                            vertical: 8.0 * scale,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE1F2EC),
                            borderRadius: BorderRadius.circular(8.0 * scale),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '600 ج.م',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF0F7464),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 13.0 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(width: 8.0 * scale),
                              Flexible(
                                child: Text(
                                  'الإجمالي النهائي:',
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
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Expiry Banner
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 416.0 * yScale,
                  child: Container(
                    padding: EdgeInsets.all(12.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDF2DA),
                      borderRadius: BorderRadius.circular(12.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFF2D49B),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'ينتهي صلاحية هذا العرض خلال',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF7C4A03),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.0 * scale,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '23 ساعة و 59 دقيقة',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFFB4690E),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 11.0 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 8.0 * scale),
                        Icon(
                          Icons.access_time,
                          color: const Color(0xFFD97706),
                          size: 18.0 * scale,
                        ),
                      ],
                    ),
                  ),
                ),

                // Approve Button
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 508.0 * yScale,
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
                        onTap: onApprove,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'الموافقة على العرض',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 12.5 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(width: 8.0 * scale),
                              Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 16.5 * scale,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Reject Button
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 564.0 * yScale,
                  height: 42.0 * scale,
                  child: OutlinedButton(
                    onPressed: onReject ?? () => Navigator.of(context).maybePop(),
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
                    child: Text(
                      'رفض العرض',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: const Color(0xFF14191D),
                        fontFamily: 'NotoKufiArabic',
                        fontFamilyFallback: const ['NotoSans'],
                        fontSize: 12.0 * scale,
                        fontWeight: FontWeight.w700,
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

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.scale,
    required this.label,
    required this.value,
  });

  final double scale;
  final String label;
  final String value;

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
              color: const Color(0xFF14191D),
              fontFamily: 'NotoKufiArabic',
              fontFamilyFallback: const ['NotoSans'],
              fontSize: 11.0 * scale,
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
            fontSize: 10.5 * scale,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
