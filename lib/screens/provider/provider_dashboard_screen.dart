import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P6: Provider Dashboard ("لوحة التحكم")
class ProviderDashboardScreen extends StatefulWidget {
  const ProviderDashboardScreen({
    super.key,
    this.onViewNewRequests,
    this.onOpenServices,
    this.onOpenCalendar,
    this.onOpenProfile,
  });

  final VoidCallback? onViewNewRequests;
  final VoidCallback? onOpenServices;
  final VoidCallback? onOpenCalendar;
  final VoidCallback? onOpenProfile;

  @override
  State<ProviderDashboardScreen> createState() =>
      _ProviderDashboardScreenState();
}

class _ProviderDashboardScreenState extends State<ProviderDashboardScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  int _navIndex = 0;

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

                // Top Header: Notification Bell (left) + Title (center) + Avatar (right)
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 40.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Icon(
                            Icons.notifications_none_outlined,
                            color: const Color(0xFF1F4A4E),
                            size: 22.0 * scale,
                          ),
                          Positioned(
                            right: 1,
                            top: 1,
                            child: Container(
                              width: 7.0 * scale,
                              height: 7.0 * scale,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFDC2626),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'لوحة التحكم',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 14.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      CircleAvatar(
                        radius: 17.0 * scale,
                        backgroundColor: const Color(0xFFE1E7EA),
                        backgroundImage: const AssetImage(
                          'assets/images/handyman_reconstructed.png',
                        ),
                      ),
                    ],
                  ),
                ),

                // Greeting
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 90.0 * yScale,
                  child: Column(
                    children: [
                      Text(
                        'مرحبًا أحمد 👋',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 16.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 2.0 * scale),
                      Text(
                        'مقدم خدمة معتمد',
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

                // 2x2 KPI Grid
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 156.0 * yScale,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _KpiCard(
                              scale: scale,
                              value: '4',
                              label: 'أعمال جارية',
                              icon: Icons.build_outlined,
                              iconColor: const Color(0xFF0F7464),
                            ),
                          ),
                          SizedBox(width: 10.0 * scale),
                          Expanded(
                            child: _KpiCard(
                              scale: scale,
                              value: '12',
                              label: 'طلبات جديدة',
                              icon: Icons.assignment_outlined,
                              iconColor: const Color(0xFFEF9F2B),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.0 * scale),
                      Row(
                        children: [
                          Expanded(
                            child: _KpiCard(
                              scale: scale,
                              value: '214',
                              label: 'تقييمًا',
                              icon: Icons.star,
                              iconColor: const Color(0xFFF59E0B),
                            ),
                          ),
                          SizedBox(width: 10.0 * scale),
                          Expanded(
                            child: _KpiCard(
                              scale: scale,
                              value: '4.8 ★',
                              label: 'متوسط التقييم',
                              icon: Icons.thumb_up_alt_outlined,
                              iconColor: const Color(0xFF0F7464),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // CTA: "-> عرض الطلبات الجديدة"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 388.0 * yScale,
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
                        onTap: widget.onViewNewRequests,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  'عرض الطلبات الجديدة',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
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

                // Monthly Earnings Card
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 454.0 * yScale,
                  height: 92.0 * scale,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F9FA),
                      borderRadius: BorderRadius.circular(14.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFDCE3E5),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(
                          Icons.bar_chart_rounded,
                          color: const Color(0xFF0F7464),
                          size: 38.0 * scale,
                        ),
                        SizedBox(width: 8.0 * scale),
                        Flexible(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'إجمالي الأرباح (هذا الشهر)',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF5E6B6E),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.0 * scale,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 4.0 * scale),
                              Text(
                                '8,450 ريال',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF14191D),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 17.0 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom Navigation Bar (5 tabs)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 62.0 * scale,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFA),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(18.0 * scale),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 10.0 * scale,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: _NavBtn(
                            scale: scale,
                            icon: Icons.person_outline,
                            label: 'حسابي',
                            active: _navIndex == 4,
                            onTap: () {
                              setState(() => _navIndex = 4);
                              widget.onOpenProfile?.call();
                            },
                          ),
                        ),
                        Expanded(
                          child: _NavBtn(
                            scale: scale,
                            icon: Icons.calendar_today_outlined,
                            label: 'التقويم',
                            active: _navIndex == 3,
                            onTap: () {
                              setState(() => _navIndex = 3);
                              widget.onOpenCalendar?.call();
                            },
                          ),
                        ),
                        Expanded(
                          child: _NavBtn(
                            scale: scale,
                            icon: Icons.handyman_outlined,
                            label: 'الخدمات',
                            active: _navIndex == 2,
                            onTap: () {
                              setState(() => _navIndex = 2);
                              widget.onOpenServices?.call();
                            },
                          ),
                        ),
                        Expanded(
                          child: _NavBtn(
                            scale: scale,
                            icon: Icons.mail_outline,
                            label: 'الطلبات',
                            active: _navIndex == 1,
                            onTap: () {
                              setState(() => _navIndex = 1);
                              widget.onViewNewRequests?.call();
                            },
                          ),
                        ),
                        Expanded(
                          child: _NavBtn(
                            scale: scale,
                            icon: Icons.home,
                            label: 'الرئيسية',
                            active: _navIndex == 0,
                            onTap: () => setState(() => _navIndex = 0),
                          ),
                        ),
                      ],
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

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.scale,
    required this.value,
    required this.label,
    required this.icon,
    required this.iconColor,
  });

  final double scale;
  final String value;
  final String label;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100.0 * scale,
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: iconColor, size: 28.0 * scale),
          SizedBox(width: 6.0 * scale),
          Flexible(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: const Color(0xFF14191D),
                    fontFamily: 'NotoSans',
                    fontSize: 17.5 * scale,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4.0 * scale),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: const Color(0xFF4B595C),
                    fontFamily: 'NotoKufiArabic',
                    fontFamilyFallback: const ['NotoSans'],
                    fontSize: 9.8 * scale,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  const _NavBtn({
    required this.scale,
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final double scale;
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color c =
        active ? const Color(0xFF0F7464) : const Color(0xFF5E6B6E);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: c, size: 20.0 * scale),
          SizedBox(height: 2.0 * scale),
          Text(
            label,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: c,
              fontFamily: 'NotoKufiArabic',
              fontFamilyFallback: const ['NotoSans'],
              fontSize: 8.5 * scale,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
