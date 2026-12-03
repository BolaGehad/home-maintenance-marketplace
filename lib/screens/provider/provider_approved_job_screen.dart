import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P10: Approved Job Details ("تفاصيل العمل المعتمد")
class ProviderApprovedJobScreen extends StatelessWidget {
  const ProviderApprovedJobScreen({
    super.key,
    this.onBack,
    this.onStartJob,
  });

  final VoidCallback? onBack;
  final VoidCallback? onStartJob;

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
                          'تفاصيل العمل المعتمد',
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
                      SizedBox(width: 20.0 * scale),
                    ],
                  ),
                ),

                // Confirmed Pill + Job ID
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 84.0 * yScale,
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.0 * scale,
                          vertical: 6.0 * scale,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDEF1E8),
                          borderRadius: BorderRadius.circular(18.0 * scale),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                'تم تأكيد العمل',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF0F7464),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 11.0 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            SizedBox(width: 6.0 * scale),
                            Icon(
                              Icons.check_circle,
                              color: const Color(0xFF118B56),
                              size: 16.0 * scale,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8.0 * scale),
                      Text(
                        'رقم العمل: #HM-12873',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF4B595C),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                // Service Title Banner
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 162.0 * yScale,
                  height: 48.0 * scale,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F9FA),
                      borderRadius: BorderRadius.circular(12.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFDCE3E5),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Flexible(
                          child: Text(
                            'صيانة مكيف سبليت',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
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
                        SizedBox(width: 10.0 * scale),
                        Icon(
                          Icons.ac_unit,
                          color: const Color(0xFF0F7464),
                          size: 22.0 * scale,
                        ),
                      ],
                    ),
                  ),
                ),

                // Job Metadata Card
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 224.0 * yScale,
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
                        _JobRow(
                          scale: scale,
                          icon: Icons.person_outline,
                          label: 'العميل',
                          value: 'خالد العتيبي',
                        ),
                        SizedBox(height: 14.0 * scale),
                        _JobRow(
                          scale: scale,
                          icon: Icons.location_on_outlined,
                          label: 'الموقع',
                          value: 'الرياض - حي الياسمين',
                        ),
                        SizedBox(height: 14.0 * scale),
                        _JobRow(
                          scale: scale,
                          icon: Icons.calendar_today_outlined,
                          label: 'موعد التنفيذ',
                          value: 'غدًا، 10:00 ص',
                        ),
                        SizedBox(height: 14.0 * scale),
                        _JobRow(
                          scale: scale,
                          icon: Icons.payments_outlined,
                          label: 'القيمة المتفق عليها',
                          value: '350 ريال',
                          highlight: true,
                        ),
                      ],
                    ),
                  ),
                ),

                // Start Job CTA: "-> بدء تنفيذ العمل"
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
                        onTap: onStartJob,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  'بدء تنفيذ العمل',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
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
                              SizedBox(width: 8.0 * scale),
                              Icon(
                                Icons.arrow_forward,
                                color: Colors.white,
                                size: 17.0 * scale,
                              ),
                            ],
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

class _JobRow extends StatelessWidget {
  const _JobRow({
    required this.scale,
    required this.icon,
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final double scale;
  final IconData icon;
  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: Column(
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
                  fontSize: 9.2 * scale,
                ),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: highlight
                      ? const Color(0xFF0F7464)
                      : const Color(0xFF14191D),
                  fontFamily: 'NotoKufiArabic',
                  fontFamilyFallback: const ['NotoSans'],
                  fontSize: highlight ? 12.5 * scale : 11.0 * scale,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 10.0 * scale),
        Icon(icon, color: const Color(0xFF0F7464), size: 19.0 * scale),
      ],
    );
  }
}
