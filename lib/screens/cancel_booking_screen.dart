import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 24: Cancel Booking ("إلغاء الحجز")
class CancelBookingScreen extends StatefulWidget {
  const CancelBookingScreen({
    super.key,
    this.onBack,
    this.onConfirmCancel,
  });

  final VoidCallback? onBack;
  final VoidCallback? onConfirmCancel;

  @override
  State<CancelBookingScreen> createState() => _CancelBookingScreenState();
}

class _CancelBookingScreenState extends State<CancelBookingScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  String _reason = 'تغيير في المواعيد';

  static const List<String> _reasons = [
    'تغيير في المواعيد',
    'تم حل المشكلة',
    'السعر غير مناسب',
    'سبب آخر',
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
                        'إلغاء الحجز',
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

                // Warning Triangle & Question
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 84.0 * yScale,
                  child: Column(
                    children: [
                      Container(
                        width: 56.0 * scale,
                        height: 56.0 * scale,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFF59E0B).withValues(alpha: 0.14),
                        ),
                        child: Icon(
                          Icons.warning_amber_rounded,
                          color: const Color(0xFFF59E0B),
                          size: 36.0 * scale,
                        ),
                      ),
                      SizedBox(height: 10.0 * scale),
                      Text(
                        'هل تريد إلغاء هذا الحجز؟',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 13.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                // Booking Summary Card
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 192.0 * yScale,
                  child: Container(
                    padding: EdgeInsets.all(12.0 * scale),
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
                        _DetailRow(
                          scale: scale,
                          label: 'رقم الحجز:',
                          value: '#HM-45871',
                        ),
                        SizedBox(height: 8.0 * scale),
                        _DetailRow(
                          scale: scale,
                          label: 'الخدمة:',
                          value: 'صيانة سباكة',
                        ),
                        SizedBox(height: 8.0 * scale),
                        _DetailRow(
                          scale: scale,
                          label: 'مقدم الخدمة:',
                          value: 'م/ أحمد السيد',
                        ),
                      ],
                    ),
                  ),
                ),

                // Cancellation Reason Dropdown
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 308.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'سبب الإلغاء',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 11.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6.0 * scale),
                      Container(
                        height: 42.0 * scale,
                        padding: EdgeInsets.symmetric(horizontal: 12.0 * scale),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F8F9),
                          borderRadius: BorderRadius.circular(11.0 * scale),
                          border: Border.all(
                            color: const Color(0xFFC9D3D7),
                            width: 1.0 * scale,
                          ),
                        ),
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _reason,
                              isExpanded: true,
                              icon: Icon(
                                Icons.keyboard_arrow_down,
                                color: const Color(0xFF14191D),
                                size: 18.0 * scale,
                              ),
                              style: TextStyle(
                                color: const Color(0xFF14191D),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 10.5 * scale,
                                fontWeight: FontWeight.w600,
                              ),
                              items: _reasons
                                  .map(
                                    (e) => DropdownMenuItem<String>(
                                      value: e,
                                      alignment: Alignment.centerRight,
                                      child: Text(e, textDirection: TextDirection.rtl),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) setState(() => _reason = v);
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Policy Info Banner
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 394.0 * yScale,
                  child: Container(
                    padding: EdgeInsets.all(12.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE4F2EE),
                      borderRadius: BorderRadius.circular(12.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFC8DFD8),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Text(
                            'قد يتم تطبيق رسوم وفقًا لسياسة المنصة.',
                            textAlign: TextAlign.right,
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: const Color(0xFF1F4A4E),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 9.8 * scale,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(width: 8.0 * scale),
                        Icon(
                          Icons.info_outline,
                          color: const Color(0xFF0F7464),
                          size: 18.0 * scale,
                        ),
                      ],
                    ),
                  ),
                ),

                // Confirm Cancel Button (Red Outlined)
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 508.0 * yScale,
                  height: 44.0 * scale,
                  child: OutlinedButton(
                    onPressed: widget.onConfirmCancel,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color(0xFFFDECEC),
                      foregroundColor: const Color(0xFFDC2626),
                      side: BorderSide(
                        color: const Color(0xFFDC2626),
                        width: 1.2 * scale,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22.0 * scale),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            'تأكيد الإلغاء',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 12.5 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(width: 6.0 * scale),
                        Icon(Icons.delete_outline, size: 17.0 * scale),
                      ],
                    ),
                  ),
                ),

                // Back Link
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 572.0 * yScale,
                  child: Center(
                    child: GestureDetector(
                      onTap: widget.onBack ??
                          () => Navigator.of(context).maybePop(),
                      child: Text(
                        'الرجوع',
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
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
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
              fontSize: 10.5 * scale,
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
