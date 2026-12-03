import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P8: Incoming Request Details ("تفاصيل الطلب #HM-12873")
class ProviderRequestDetailsScreen extends StatelessWidget {
  const ProviderRequestDetailsScreen({
    super.key,
    this.onBack,
    this.onSendOffer,
  });

  final VoidCallback? onBack;
  final VoidCallback? onSendOffer;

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
                          'تفاصيل الطلب',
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

                // Order ID Pill
                Positioned(
                  left: 0,
                  right: 0,
                  top: 76.0 * yScale,
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.0 * scale,
                        vertical: 4.0 * scale,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7ECEE),
                        borderRadius: BorderRadius.circular(12.0 * scale),
                      ),
                      child: Text(
                        '#HM-12873',
                        style: TextStyle(
                          color: const Color(0xFF1F4A4E),
                          fontFamily: 'NotoSans',
                          fontSize: 10.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),

                // Details Card
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 118.0 * yScale,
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
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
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
                                  fontSize: 13.0 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.0 * scale),
                            Icon(
                              Icons.ac_unit,
                              color: const Color(0xFF0F7464),
                              size: 20.0 * scale,
                            ),
                          ],
                        ),
                        SizedBox(height: 12.0 * scale),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        SizedBox(height: 12.0 * scale),
                        Text(
                          'تفاصيل الطلب',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 11.0 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4.0 * scale),
                        Text(
                          'المكيف لا يبرد بشكل جيد ويصدر صوتًا عاليًا.',
                          textAlign: TextAlign.right,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF4B595C),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 10.2 * scale,
                            height: 1.4,
                          ),
                        ),
                        SizedBox(height: 14.0 * scale),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        SizedBox(height: 12.0 * scale),
                        _MetaRow(
                          scale: scale,
                          icon: Icons.location_on_outlined,
                          label: 'الموقع',
                          value: 'الرياض - حي الياسمين',
                        ),
                        SizedBox(height: 12.0 * scale),
                        _MetaRow(
                          scale: scale,
                          icon: Icons.access_time,
                          label: 'موعد مقترح من العميل',
                          value: 'غدًا، 10:00 ص',
                        ),
                        SizedBox(height: 12.0 * scale),
                        _MetaRow(
                          scale: scale,
                          icon: Icons.person_outline,
                          label: 'العميل',
                          value: 'خالد العتيبي',
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom Action Bar: Call button + "إرسال عرض / مراسلة العميل"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 562.0 * yScale,
                  height: 46.0 * scale,
                  child: Row(
                    children: [
                      Container(
                        width: 46.0 * scale,
                        height: 46.0 * scale,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F8F9),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFD0D8DC),
                            width: 1.0 * scale,
                          ),
                        ),
                        child: Icon(
                          Icons.phone_outlined,
                          color: const Color(0xFF0F7464),
                          size: 20.0 * scale,
                        ),
                      ),
                      SizedBox(width: 10.0 * scale),
                      Expanded(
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
                              onTap: onSendOffer,
                              child: Center(
                                child: Text(
                                  'تقديم عرض للعميل',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'NotoKufiArabic',
                                    fontFamilyFallback: const ['NotoSans'],
                                    fontSize: 12.8 * scale,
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
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({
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
        SizedBox(width: 10.0 * scale),
        Icon(icon, color: const Color(0xFF0F7464), size: 19.0 * scale),
      ],
    );
  }
}
