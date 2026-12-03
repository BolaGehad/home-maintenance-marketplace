import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 3: Onboarding Step 2 ("خدمات موثوقة وبجودة عالية")
///
/// Reconstructed from `media_1796100832645_511dd88f.jpg` using the shared
/// 288x650 reference coordinate system.
class TrustedServicesScreen extends StatelessWidget {
  const TrustedServicesScreen({
    super.key,
    this.illustrationProvider,
    this.onBack,
    this.onSkip,
    this.onNext,
  });

  /// Optional illustration provider; defaults to the high-resolution
  /// reconstructed asset.
  final ImageProvider? illustrationProvider;
  final VoidCallback? onBack;
  final VoidCallback? onSkip;
  final VoidCallback? onNext;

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

                // Top-left back arrow
                Positioned(
                  left: 16.0 * scale,
                  top: 40.0 * yScale,
                  child: GestureDetector(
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
                ),

                // Top-right "تخطي" (Skip) button
                Positioned(
                  right: 18.0 * scale,
                  top: 44.0 * yScale,
                  child: GestureDetector(
                    onTap: onSkip,
                    child: Text(
                      'تخطي',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: const Color(0xFF1F4A4E),
                        fontFamily: 'NotoKufiArabic',
                        fontFamilyFallback: const ['NotoSans'],
                        fontSize: 13.0 * scale,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                // Center smartphone / map / verification badge illustration
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 94.0 * yScale,
                  height: 256.0 * yScale,
                  child: Center(
                    child: Image(
                      image: illustrationProvider ??
                          const AssetImage(
                            'assets/images/trusted_services_reconstructed.png',
                          ),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // Bold Arabic Headline
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 382.0 * yScale,
                  child: Text(
                    'خدمات موثوقة\nوبجودة عالية',
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: const Color(0xFF14191D),
                      fontFamily: 'NotoKufiArabic',
                      fontFamilyFallback: const ['NotoSans'],
                      fontSize: 19.0 * scale,
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
                  ),
                ),

                // Subtitle description
                Positioned(
                  left: 20.0 * scale,
                  right: 20.0 * scale,
                  top: 458.0 * yScale,
                  child: Text(
                    'فنيون معتمدون، تقييمات حقيقية،\nوضمان على الخدمات لراحة بالك.',
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: const Color(0xFF5E6B6E),
                      fontFamily: 'NotoKufiArabic',
                      fontFamilyFallback: const ['NotoSans'],
                      fontSize: 11.6 * scale,
                      fontWeight: FontWeight.w500,
                      height: 1.48,
                    ),
                  ),
                ),

                // Pagination dots (3 dots, middle dot active)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 534.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _Dot(size: 7.5 * scale, active: false),
                      SizedBox(width: 8.5 * scale),
                      _Dot(size: 7.5 * scale, active: true),
                      SizedBox(width: 8.5 * scale),
                      _Dot(size: 7.5 * scale, active: false),
                    ],
                  ),
                ),

                // Primary CTA pill button: "التالي"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 572.0 * yScale,
                  height: 50.0 * scale,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25.0 * scale),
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
                        borderRadius: BorderRadius.circular(25.0 * scale),
                        onTap: onNext,
                        child: Center(
                          child: Text(
                            'التالي',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 14.5 * scale,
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

class _Dot extends StatelessWidget {
  const _Dot({
    required this.size,
    required this.active,
  });

  final double size;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? const Color(0xFF0F7464) : const Color(0xFFC5CDD0),
      ),
    );
  }
}
