import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';
import '../../widgets/service_badge_icon.dart';

/// Provider P7: Incoming Requests ("الطلبات الواردة")
class ProviderIncomingRequestsScreen extends StatefulWidget {
  const ProviderIncomingRequestsScreen({
    super.key,
    this.onBack,
    this.onSelectRequest,
  });

  final VoidCallback? onBack;
  final VoidCallback? onSelectRequest;

  @override
  State<ProviderIncomingRequestsScreen> createState() =>
      _ProviderIncomingRequestsScreenState();
}

class _ProviderIncomingRequestsScreenState
    extends State<ProviderIncomingRequestsScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  int _tab = 0; // 0: جديدة (5), 1: قيد التنفيذ (4)

  static const List<
      ({String title, String location, String time, ServiceBadgeType icon})>
      _requests = [
    (
      title: 'صيانة مكيف سبليت',
      location: 'الرياض - حي الياسمين',
      time: 'منذ 10 دقائق',
      icon: ServiceBadgeType.airConditioning,
    ),
    (
      title: 'إصلاح تسريب مياه',
      location: 'الرياض - حي النزهة',
      time: 'منذ 25 دقيقة',
      icon: ServiceBadgeType.plumbing,
    ),
    (
      title: 'مشكلة في الكهرباء',
      location: 'الرياض - حي الروضة',
      time: 'منذ 40 دقيقة',
      icon: ServiceBadgeType.electricity,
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
                        onTap: widget.onBack ??
                            () => Navigator.of(context).maybePop(),
                        behavior: HitTestBehavior.opaque,
                        child: Icon(
                          Icons.arrow_back,
                          color: const Color(0xFF1F4A4E),
                          size: 20.0 * scale,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          'الطلبات الواردة',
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

                // Tabs: "قيد التنفيذ (4)" | "جديدة (5)"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 82.0 * yScale,
                  height: 36.0 * scale,
                  child: Container(
                    padding: EdgeInsets.all(3.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7ECEE),
                      borderRadius: BorderRadius.circular(18.0 * scale),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _tab = 1),
                            child: Container(
                              decoration: BoxDecoration(
                                color: _tab == 1
                                    ? const Color(0xFF0F7464)
                                    : Colors.transparent,
                                borderRadius:
                                    BorderRadius.circular(15.0 * scale),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'قيد التنفيذ (4)',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: _tab == 1
                                      ? Colors.white
                                      : const Color(0xFF4B595C),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.2 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _tab = 0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: _tab == 0
                                    ? const Color(0xFF0F7464)
                                    : Colors.transparent,
                                borderRadius:
                                    BorderRadius.circular(15.0 * scale),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'جديدة (5)',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: _tab == 0
                                      ? Colors.white
                                      : const Color(0xFF4B595C),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.2 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Requests List
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 134.0 * yScale,
                  bottom: 16.0 * yScale,
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: _requests.length,
                    separatorBuilder: (_, _) => SizedBox(height: 10.0 * scale),
                    itemBuilder: (context, index) {
                      final r = _requests[index];
                      return GestureDetector(
                        onTap: widget.onSelectRequest,
                        child: Container(
                          padding: EdgeInsets.all(13.0 * scale),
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
                                color: const Color(0xFF1F4A4E),
                                size: 20.0 * scale,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      r.title,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        color: const Color(0xFF14191D),
                                        fontFamily: 'NotoKufiArabic',
                                        fontFamilyFallback: const ['NotoSans'],
                                        fontSize: 12.0 * scale,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 3.0 * scale),
                                    Text(
                                      r.location,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        color: const Color(0xFF4B595C),
                                        fontFamily: 'NotoKufiArabic',
                                        fontFamilyFallback: const ['NotoSans'],
                                        fontSize: 9.8 * scale,
                                      ),
                                    ),
                                    SizedBox(height: 2.0 * scale),
                                    Text(
                                      r.time,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        color: const Color(0xFF7D898D),
                                        fontFamily: 'NotoKufiArabic',
                                        fontFamilyFallback: const ['NotoSans'],
                                        fontSize: 8.8 * scale,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12.0 * scale),
                              ServiceGlyphIcon(
                                type: r.icon,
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
