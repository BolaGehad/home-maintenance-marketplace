import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/request_step_progress_bar.dart';

/// Screen 16: Create Maintenance Request - Step 5 ("مراجعة الطلب وإرساله")
///
/// Reconstructed from panel 8 of `media_1796103572483_65042b23.png`.
class CreateRequestStep5Screen extends StatelessWidget {
  const CreateRequestStep5Screen({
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
                        onTap: onBack ?? () => Navigator.of(context).maybePop(),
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
                          'إنشاء طلب صيانة (5 من 5)',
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

                // 5-Step Progress Indicator (Step 5 active, 1-4 completed)
                Positioned(
                  left: 28.0 * scale,
                  right: 28.0 * scale,
                  top: 76.0 * yScale,
                  child: RequestStepProgressBar(scale: scale, activeStep: 5),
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
                              'مراجعة الطلب وإرساله',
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
                            Icons.assignment_outlined,
                            color: const Color(0xFFEF9F2B),
                            size: 22.0 * scale,
                          ),
                        ],
                      ),
                      SizedBox(height: 6.0 * scale),
                      Text(
                        'راجع تفاصيل طلبك قبل الإرسال.',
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

                // Summary Card
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 184.0 * yScale,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6F8F9),
                      borderRadius: BorderRadius.circular(14.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFD0D8DC),
                        width: 1.0 * scale,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.03),
                          blurRadius: 8.0 * scale,
                          offset: Offset(0, 2.0 * scale),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _SummaryRow(
                          scale: scale,
                          icon: Icons.ac_unit,
                          iconColor: const Color(0xFF0F7464),
                          label: 'الخدمة',
                          value: 'صيانة تكييف',
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _SummaryRow(
                          scale: scale,
                          icon: Icons.edit_outlined,
                          iconColor: const Color(0xFFEF9F2B),
                          label: 'وصف المشكلة',
                          value: 'المكيف لا يبرد بشكل جيد، وتوجد...',
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _SummaryRow(
                          scale: scale,
                          icon: Icons.image_outlined,
                          iconColor: const Color(0xFF0F7464),
                          label: 'الصور',
                          value: 'صورتان مرفقتان.',
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _SummaryRow(
                          scale: scale,
                          icon: Icons.location_on_outlined,
                          iconColor: const Color(0xFFEF9F2B),
                          label: 'الموقع',
                          value: 'الرياض، حي الياسمين',
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _SummaryRow(
                          scale: scale,
                          icon: Icons.calendar_today_outlined,
                          iconColor: const Color(0xFFEF9F2B),
                          label: 'الموعد',
                          value: 'الاثنين 27 يناير\n(4:00 - 8:00 مساءً)',
                        ),
                      ],
                    ),
                  ),
                ),

                // Submit Pill Button: "✓ إرسال الطلب"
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
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color(0xFF0F7464).withValues(alpha: 0.22),
                          blurRadius: 12.0 * scale,
                          offset: Offset(0, 4.0 * scale),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(23.0 * scale),
                        onTap: onSubmit,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'إرسال الطلب',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 13.5 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(width: 8.0 * scale),
                              Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 17.5 * scale,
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

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.scale,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  final double scale;
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 12.0 * scale,
        vertical: 11.0 * scale,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  label,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: const Color(0xFF14191D),
                    fontFamily: 'NotoKufiArabic',
                    fontFamilyFallback: const ['NotoSans'],
                    fontSize: 10.5 * scale,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 2.0 * scale),
                Text(
                  value,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: const Color(0xFF4B595C),
                    fontFamily: 'NotoKufiArabic',
                    fontFamilyFallback: const ['NotoSans'],
                    fontSize: 9.8 * scale,
                    fontWeight: FontWeight.w500,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10.0 * scale),
          Icon(icon, color: iconColor, size: 18.0 * scale),
        ],
      ),
    );
  }
}
