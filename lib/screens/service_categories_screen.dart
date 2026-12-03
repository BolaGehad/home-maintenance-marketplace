import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/service_badge_icon.dart';

/// Screen 10: Service Categories ("تصنيفات الخدمات")
///
/// Reconstructed from panel 2 of `media_1796102295203_2f408666.jpg`.
class ServiceCategoriesScreen extends StatelessWidget {
  const ServiceCategoriesScreen({
    super.key,
    this.onBack,
    this.onSelectCategory,
  });

  final VoidCallback? onBack;
  final ValueChanged<String>? onSelectCategory;

  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  static const List<({String title, ServiceBadgeType icon})> _categories = [
    (title: 'سباكة', icon: ServiceBadgeType.plumbing),
    (title: 'كهرباء', icon: ServiceBadgeType.electricity),
    (title: 'تكييف', icon: ServiceBadgeType.airConditioning),
    (title: 'دهان', icon: ServiceBadgeType.painting),
    (title: 'نجارة', icon: ServiceBadgeType.carpentry),
    (title: 'أعمال عامة', icon: ServiceBadgeType.tools),
    (title: 'أجهزة منزلية', icon: ServiceBadgeType.appliances),
    (title: 'أخرى', icon: ServiceBadgeType.other),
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
                  top: 42.0 * yScale,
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

                // Right-aligned Title & Subtitle
                Positioned(
                  right: 16.0 * scale,
                  left: 16.0 * scale,
                  top: 78.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'تصنيفات الخدمات',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 18.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4.0 * scale),
                      Text(
                        'اختر الفئة المناسبة لاحتياجك',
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
                  ),
                ),

                // 2x4 Grid of 8 Category Cards
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 146.0 * yScale,
                  bottom: 24.0 * yScale,
                  child: GridView.builder(
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12.0 * scale,
                      mainAxisSpacing: 12.0 * scale,
                      childAspectRatio: 1.15,
                    ),
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final item = _categories[index];
                      return GestureDetector(
                        onTap: () => onSelectCategory?.call(item.title),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFF6F8F9),
                            borderRadius: BorderRadius.circular(14.0 * scale),
                            border: Border.all(
                              color: const Color(0xFFDCE3E5),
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
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ServiceGlyphIcon(
                                type: item.icon,
                                size: 36.0 * scale,
                              ),
                              SizedBox(height: 10.0 * scale),
                              Text(
                                item.title,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF14191D),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 11.5 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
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

