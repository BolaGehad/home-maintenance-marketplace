import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/service_badge_icon.dart';

/// Screen 28: Orders History ("سجل الطلبات")
class OrdersHistoryScreen extends StatefulWidget {
  const OrdersHistoryScreen({
    super.key,
    this.onBack,
    this.onSelectOrder,
  });

  final VoidCallback? onBack;
  final VoidCallback? onSelectOrder;

  @override
  State<OrdersHistoryScreen> createState() => _OrdersHistoryScreenState();
}

class _OrdersHistoryScreenState extends State<OrdersHistoryScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  int _selectedFilter = 0; // 0: الكل, 1: مكتملة, 2: قيد التنفيذ, 3: ملغاة

  static const List<String> _filters = [
    'ملغاة',
    'قيد التنفيذ',
    'مكتملة',
    'الكل',
  ];

  static const List<
      ({
        String id,
        String service,
        String date,
        String status,
        String price,
        ServiceBadgeType icon,
        Color badgeBg,
        Color badgeText,
      })> _orders = [
    (
      id: '#HM-45871',
      service: 'صيانة سباكة',
      date: '11 يناير 2025',
      status: 'مكتملة',
      price: '600 ج.م',
      icon: ServiceBadgeType.tools,
      badgeBg: Color(0xFFDEF1E8),
      badgeText: Color(0xFF0F7464),
    ),
    (
      id: '#HM-44620',
      service: 'صيانة كهرباء',
      date: '14 يناير 2025',
      status: 'قيد التنفيذ',
      price: '450 ج.م',
      icon: ServiceBadgeType.electricity,
      badgeBg: Color(0xFFFDF2DA),
      badgeText: Color(0xFFB4690E),
    ),
    (
      id: '#HM-44105',
      service: 'صيانة تكييف',
      date: '8 يناير 2025',
      status: 'ملغاة',
      price: '1,200 ج.م',
      icon: ServiceBadgeType.airConditioning,
      badgeBg: Color(0xFFFDECEC),
      badgeText: Color(0xFFDC2626),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final String activeFilterLabel = _filters[3 - _selectedFilter];
    final filteredOrders = _selectedFilter == 0
        ? _orders
        : _orders.where((o) => o.status == activeFilterLabel).toList();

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
                        'سجل الطلبات',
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

                // Filter Tabs (RTL: الكل on right)
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 80.0 * yScale,
                  height: 32.0 * scale,
                  child: Row(
                    children: List.generate(_filters.length, (i) {
                      final int rtlIndex = 3 - i;
                      final bool active = _selectedFilter == rtlIndex;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 3 * scale),
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _selectedFilter = rtlIndex),
                            child: Container(
                              decoration: BoxDecoration(
                                color: active
                                    ? const Color(0xFF0F7464)
                                    : const Color(0xFFF6F8F9),
                                borderRadius:
                                    BorderRadius.circular(10.0 * scale),
                                border: active
                                    ? null
                                    : Border.all(
                                        color: const Color(0xFFDCE3E5),
                                        width: 1.0 * scale,
                                      ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                _filters[i],
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: active
                                      ? Colors.white
                                      : const Color(0xFF4B595C),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 9.2 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),

                // Order Cards List
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 126.0 * yScale,
                  bottom: 16.0 * yScale,
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: filteredOrders.length,
                    separatorBuilder: (_, _) => SizedBox(height: 10.0 * scale),
                    itemBuilder: (context, index) {
                      final o = filteredOrders[index];
                      return GestureDetector(
                        onTap: widget.onSelectOrder,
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
                          child: Row(
                            children: [
                              Icon(
                                Icons.chevron_left,
                                color: const Color(0xFF5E6B6E),
                                size: 18.0 * scale,
                              ),
                              SizedBox(width: 6.0 * scale),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8.0 * scale,
                                      vertical: 3.0 * scale,
                                    ),
                                    decoration: BoxDecoration(
                                      color: o.badgeBg,
                                      borderRadius:
                                          BorderRadius.circular(10.0 * scale),
                                    ),
                                    child: Text(
                                      o.status,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        color: o.badgeText,
                                        fontFamily: 'NotoKufiArabic',
                                        fontFamilyFallback: const ['NotoSans'],
                                        fontSize: 8.5 * scale,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 12.0 * scale),
                                  Text(
                                    o.price,
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: const Color(0xFF14191D),
                                      fontFamily: 'NotoKufiArabic',
                                      fontFamilyFallback: const ['NotoSans'],
                                      fontSize: 10.5 * scale,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      o.id,
                                      style: TextStyle(
                                        color: const Color(0xFF5E6B6E),
                                        fontFamily: 'NotoSans',
                                        fontSize: 9.2 * scale,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 2.0 * scale),
                                    Text(
                                      o.service,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        color: const Color(0xFF14191D),
                                        fontFamily: 'NotoKufiArabic',
                                        fontFamilyFallback: const ['NotoSans'],
                                        fontSize: 11.5 * scale,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 2.0 * scale),
                                    Text(
                                      o.date,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        color: const Color(0xFF5E6B6E),
                                        fontFamily: 'NotoKufiArabic',
                                        fontFamilyFallback: const ['NotoSans'],
                                        fontSize: 9.0 * scale,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 10.0 * scale),
                              ServiceGlyphIcon(
                                type: o.icon,
                                size: 28.0 * scale,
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
