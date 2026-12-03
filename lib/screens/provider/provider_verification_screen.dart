import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P5: Account Verification Status ("حالة التحقق من الحساب")
class ProviderVerificationScreen extends StatelessWidget {
  const ProviderVerificationScreen({
    super.key,
    this.onBack,
    this.onContinueToDashboard,
  });

  final VoidCallback? onBack;
  final VoidCallback? onContinueToDashboard;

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
                          'حالة التحقق من الحساب',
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

                // Generated Verification Document Illustration
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 86.0 * yScale,
                  height: 148.0 * yScale,
                  child: Center(
                    child: Image.asset(
                      'assets/images/provider_verification_doc.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // Status Pill & Message
                Positioned(
                  left: 20.0 * scale,
                  right: 20.0 * scale,
                  top: 248.0 * yScale,
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.0 * scale,
                          vertical: 8.0 * scale,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFDF2DA),
                          borderRadius: BorderRadius.circular(18.0 * scale),
                          border: Border.all(
                            color: const Color(0xFFF2D49B),
                            width: 1.0 * scale,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'قيد المراجعة',
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: const Color(0xFFB4690E),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 11.5 * scale,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 6.0 * scale),
                            Icon(
                              Icons.access_time,
                              color: const Color(0xFFD97706),
                              size: 16.0 * scale,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 14.0 * scale),
                      Text(
                        'تم استلام طلبك بنجاح وجارٍ\nالتحقق من بياناتك ومستنداتك.',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 11.5 * scale,
                          fontWeight: FontWeight.w700,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),

                // Next Steps Card
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 368.0 * yScale,
                  child: Container(
                    padding: EdgeInsets.all(14.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF6F2),
                      borderRadius: BorderRadius.circular(14.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFC8DFD8),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'الخطوة التالية',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 11.5 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 10.0 * scale),
                        _StepCheck(scale: scale, text: 'مراجعة البيانات'),
                        SizedBox(height: 8.0 * scale),
                        _StepCheck(scale: scale, text: 'التحقق من المستندات'),
                        SizedBox(height: 8.0 * scale),
                        _StepCheck(
                          scale: scale,
                          text: 'إشعارك بالنتيجة خلال 24 - 48 ساعة',
                        ),
                      ],
                    ),
                  ),
                ),

                // Enter Provider Dashboard CTA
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
                        onTap: onContinueToDashboard,
                        child: Center(
                          child: Text(
                            'الدخول إلى لوحة التحكم',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 13.0 * scale,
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

class _StepCheck extends StatelessWidget {
  const _StepCheck({required this.scale, required this.text});

  final double scale;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: const Color(0xFF1F3B3D),
              fontFamily: 'NotoKufiArabic',
              fontFamilyFallback: const ['NotoSans'],
              fontSize: 10.0 * scale,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(width: 8.0 * scale),
        Icon(
          Icons.check_circle,
          color: const Color(0xFF118B56),
          size: 16.0 * scale,
        ),
      ],
    );
  }
}
