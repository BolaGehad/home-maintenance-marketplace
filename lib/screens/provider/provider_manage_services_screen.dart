import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';
import '../../widgets/service_badge_icon.dart';

/// Provider P13: Manage Services ("إدارة الخدمات")
class ProviderManageServicesScreen extends StatelessWidget {
  const ProviderManageServicesScreen({
    super.key,
    this.onBack,
  });

  final VoidCallback? onBack;

  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  static const List<({String title, String price, ServiceBadgeType icon})>
      _items = [
    (
      title: 'خدمات الكهرباء',
      price: 'من 150 ريال',
      icon: ServiceBadgeType.electricity,
    ),
    (
      title: 'خدمات السباكة',
      price: 'من 200 ريال',
      icon: ServiceBadgeType.plumbing,
    ),
    (
      title: 'خدمات التكييف',
      price: 'من 250 ريال',
      icon: ServiceBadgeType.airConditioning,
    ),
    (
      title: 'الدهان',
      price: 'من 35 ريال / م²',
      icon: ServiceBadgeType.painting,
    ),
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
                        onTap: onBack ?? () => Navigator.of(context).maybePop(),
                        behavior: HitTestBehavior.opaque,
                        child: Icon(
                          Icons.arrow_back,
                          color: const Color(0xFF1F4A4E),
                          size: 20.0 * scale,
                        ),
                      ),
                      Text(
                        'إدارة الخدمات',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 15.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 20.0 * scale),
                    ],
                  ),
                ),

                // Services List
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 90.0 * yScale,
                  child: Column(
                    children: _items
                        .map(
                          (item) => Padding(
                            padding: EdgeInsets.only(bottom: 12.0 * scale),
                            child: Container(
                              height: 74.0 * scale,
                              padding: EdgeInsets.symmetric(
                                horizontal: 14.0 * scale,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF7F9FA),
                                borderRadius:
                                    BorderRadius.circular(14.0 * scale),
                                border: Border.all(
                                  color: const Color(0xFFDCE3E5),
                                  width: 1.0 * scale,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.edit_outlined,
                                    color: const Color(0xFF4B595C),
                                    size: 18.0 * scale,
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          item.title,
                                          textDirection: TextDirection.rtl,
                                          style: TextStyle(
                                            color: const Color(0xFF14191D),
                                            fontFamily: 'NotoKufiArabic',
                                            fontFamilyFallback: const [
                                              'NotoSans'
                                            ],
                                            fontSize: 12.0 * scale,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        SizedBox(height: 4.0 * scale),
                                        Text(
                                          item.price,
                                          textDirection: TextDirection.rtl,
                                          style: TextStyle(
                                            color: const Color(0xFF0F7464),
                                            fontFamily: 'NotoKufiArabic',
                                            fontFamilyFallback: const [
                                              'NotoSans'
                                            ],
                                            fontSize: 10.5 * scale,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 12.0 * scale),
                                  ServiceGlyphIcon(
                                    type: item.icon,
                                    size: 30.0 * scale,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),

                // CTA: "+ إضافة خدمة جديدة"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 448.0 * yScale,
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
                        onTap: () {},
                        child: Center(
                          child: Text(
                            '+ إضافة خدمة جديدة',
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
