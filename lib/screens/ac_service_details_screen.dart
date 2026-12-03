import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 11: AC Service Details ("خدمات التكييف")
///
/// Reconstructed from panel 3 of `media_1796102295203_2f408666.jpg`.
class AcServiceDetailsScreen extends StatelessWidget {
  const AcServiceDetailsScreen({
    super.key,
    this.onBack,
    this.onCreateRequest,
  });

  final VoidCallback? onBack;
  final VoidCallback? onCreateRequest;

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

                // Top Bar: Back arrow (left) + Share icon (right)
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
                      Icon(
                        Icons.ios_share,
                        color: const Color(0xFF1F4A4E),
                        size: 19.0 * scale,
                      ),
                    ],
                  ),
                ),

                // AC Hero Illustration
                Positioned(
                  left: 12.0 * scale,
                  right: 12.0 * scale,
                  top: 66.0 * yScale,
                  height: 152.0 * yScale,
                  child: Center(
                    child: Image.asset(
                      'assets/images/ac_hero_reconstructed.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // Title & Description (right-aligned)
                Positioned(
                  right: 16.0 * scale,
                  left: 16.0 * scale,
                  top: 220.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'خدمات التكييف',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 18.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6.0 * scale),
                      Text(
                        'تركيب، صيانة، تنظيف، وإصلاح\nجميع أنواع المكيفات المنزلية.',
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF5E6B6E),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.6 * scale,
                          fontWeight: FontWeight.w500,
                          height: 1.42,
                        ),
                      ),
                    ],
                  ),
                ),

                // 3 Feature Rows
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 300.0 * yScale,
                  child: Column(
                    children: [
                      _FeatureRow(
                        scale: scale,
                        icon: Icons.verified_user,
                        iconColor: const Color(0xFF118B56),
                        text: 'فنيون معتمدون وذو خبرة',
                      ),
                      SizedBox(height: 8.0 * scale),
                      _FeatureRow(
                        scale: scale,
                        icon: Icons.access_time,
                        iconColor: const Color(0xFF0F7464),
                        text: 'خدمة سريعة في موقعك',
                      ),
                      SizedBox(height: 8.0 * scale),
                      _FeatureRow(
                        scale: scale,
                        icon: Icons.settings_suggest_outlined,
                        iconColor: const Color(0xFF0F7464),
                        text: 'ضمان على أعمال الصيانة',
                      ),
                    ],
                  ),
                ),

                // Primary CTA pill button: "إنشاء طلب صيانة ->"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 444.0 * yScale,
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
                        onTap: onCreateRequest,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'إنشاء طلب صيانة',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 13.0 * scale,
                                  fontWeight: FontWeight.w700,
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

                // "أمثلة على الخدمات" Section
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 508.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'أمثلة على الخدمات',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 12.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 10.0 * scale),
                      SizedBox(
                        height: 92.0 * scale,
                        child: Row(
                          children: [
                            Expanded(
                              child: _ExampleCard(
                                scale: scale,
                                title: 'تنظيف\nالمكيف جيد',
                                onTap: onCreateRequest,
                              ),
                            ),
                            SizedBox(width: 8.0 * scale),
                            Expanded(
                              child: _ExampleCard(
                                scale: scale,
                                title: 'إصلاح\nعطل',
                                onTap: onCreateRequest,
                              ),
                            ),
                            SizedBox(width: 8.0 * scale),
                            Expanded(
                              child: _ExampleCard(
                                scale: scale,
                                title: 'تركيب\nمكيف',
                                onTap: onCreateRequest,
                              ),
                            ),
                          ],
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

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({
    required this.scale,
    required this.icon,
    required this.iconColor,
    required this.text,
  });

  final double scale;
  final IconData icon;
  final Color iconColor;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36.0 * scale,
      padding: EdgeInsets.symmetric(horizontal: 12.0 * scale),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F8F9),
        borderRadius: BorderRadius.circular(10.0 * scale),
        border: Border.all(
          color: const Color(0xFFE1E7EA),
          width: 1.0 * scale,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: const Color(0xFF14191D),
                fontFamily: 'NotoKufiArabic',
                fontFamilyFallback: const ['NotoSans'],
                fontSize: 10.5 * scale,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: 10.0 * scale),
          Icon(icon, color: iconColor, size: 17.5 * scale),
        ],
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({
    required this.scale,
    required this.title,
    this.onTap,
  });

  final double scale;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 6.0 * scale,
          vertical: 6.0 * scale,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF6F8F9),
          borderRadius: BorderRadius.circular(12.0 * scale),
          border: Border.all(
            color: const Color(0xFFDCE3E5),
            width: 1.0 * scale,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 36.0 * scale,
              child: Image.asset(
                'assets/images/ac_hero_reconstructed.png',
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: 6.0 * scale),
            Text(
              title,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: const Color(0xFF14191D),
                fontFamily: 'NotoKufiArabic',
                fontFamilyFallback: const ['NotoSans'],
                fontSize: 9.2 * scale,
                fontWeight: FontWeight.w700,
                height: 1.25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

