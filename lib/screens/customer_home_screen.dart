import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/service_badge_icon.dart';

/// Screen 9: Customer Home ("الصفحة الرئيسية للعميل")
///
/// Reconstructed from panel 1 of `media_1796102295203_2f408666.jpg`.
class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({
    super.key,
    this.onOpenCategories,
    this.onOpenAcService,
    this.onOpenOrders,
  });

  final VoidCallback? onOpenCategories;
  final VoidCallback? onOpenAcService;
  final VoidCallback? onOpenOrders;

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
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

                // Header: Notification bell (left) + Greeting & Avatar (right)
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 42.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.notifications_none_outlined,
                        color: const Color(0xFF0F7464),
                        size: 23.0 * scale,
                      ),
                      SizedBox(width: 8.0 * scale),
                      Flexible(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'مرحبًا أحمد 👋',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: const Color(0xFF14191D),
                                      fontFamily: 'NotoKufiArabic',
                                      fontFamilyFallback: const ['NotoSans'],
                                      fontSize: 14.0 * scale,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: 2.0 * scale),
                                  Text(
                                    'ماذا تحتاج لصيانة منزلك اليوم؟',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: const Color(0xFF5E6B6E),
                                      fontFamily: 'NotoKufiArabic',
                                      fontFamilyFallback: const ['NotoSans'],
                                      fontSize: 9.2 * scale,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 10.0 * scale),
                          Container(
                            width: 40.0 * scale,
                            height: 40.0 * scale,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 1.5 * scale,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.08),
                                  blurRadius: 6.0 * scale,
                                  offset: Offset(0, 2.0 * scale),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/ahmed_avatar.jpg',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Search bar
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 106.0 * yScale,
                  height: 40.0 * scale,
                  child: GestureDetector(
                    onTap: widget.onOpenCategories,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.0 * scale),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6F8F9),
                        borderRadius: BorderRadius.circular(12.0 * scale),
                        border: Border.all(
                          color: const Color(0xFFD0D8DC),
                          width: 1.0 * scale,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Flexible(
                            child: Text(
                              'ابحث عن خدمة (مثل: كهرباء، سباكة...)',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: const Color(0xFF7D898D),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 9.5 * scale,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.0 * scale),
                          Icon(
                            Icons.search,
                            color: const Color(0xFF14191D),
                            size: 18.0 * scale,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Promotional Banner Card
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 164.0 * yScale,
                  height: 178.0 * scale,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.0 * scale),
                      gradient: const LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Color(0xFFBFE7DC),
                          Color(0xFFD9F2EA),
                          Color(0xFFE7F6F1),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0F7464).withValues(alpha: 0.08),
                          blurRadius: 10.0 * scale,
                          offset: Offset(0, 3.0 * scale),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16.0 * scale),
                      child: Stack(
                        children: [
                          // Handyman on left
                          Positioned(
                            left: -6.0 * scale,
                            bottom: 0,
                            width: 132.0 * scale,
                            height: 168.0 * scale,
                            child: Image.asset(
                              'assets/images/handyman_reconstructed.png',
                              fit: BoxFit.contain,
                              alignment: Alignment.bottomLeft,
                            ),
                          ),

                          // Text & checkmarks on right
                          Positioned(
                            right: 14.0 * scale,
                            top: 22.0 * scale,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'صيانة منزلية\nموثوقة وسريعة',
                                  textAlign: TextAlign.right,
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: const Color(0xFF14191D),
                                    fontFamily: 'NotoKufiArabic',
                                    fontFamilyFallback: const ['NotoSans'],
                                    fontSize: 13.5 * scale,
                                    fontWeight: FontWeight.w700,
                                    height: 1.3,
                                  ),
                                ),
                                SizedBox(height: 12.0 * scale),
                                _CheckItem(
                                  scale: scale,
                                  label: 'فنيون معتمدون',
                                ),
                                SizedBox(height: 5.0 * scale),
                                _CheckItem(
                                  scale: scale,
                                  label: 'أسعار واضحة',
                                ),
                                SizedBox(height: 5.0 * scale),
                                _CheckItem(
                                  scale: scale,
                                  label: 'ضمان على الخدمة',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Banner Pagination Dots (leftmost active)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 356.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _Dot(size: 6.5 * scale, active: true),
                      SizedBox(width: 6.0 * scale),
                      _Dot(size: 6.5 * scale, active: false),
                      SizedBox(width: 6.0 * scale),
                      _Dot(size: 6.5 * scale, active: false),
                    ],
                  ),
                ),

                // "أكثر الخدمات طلبًا" header
                Positioned(
                  right: 16.0 * scale,
                  left: 16.0 * scale,
                  top: 376.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: widget.onOpenCategories,
                        child: Text(
                          'عرض الكل',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF0F7464),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 9.8 * scale,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Flexible(
                        child: Text(
                          'أكثر الخدمات طلبًا',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 12.5 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 3 Popular Service Cards: كهرباء | سباكة | تكييف
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 410.0 * yScale,
                  height: 86.0 * scale,
                  child: Row(
                    children: [
                      Expanded(
                        child: _QuickServiceCard(
                          scale: scale,
                          label: 'كهرباء',
                          icon: ServiceBadgeType.electricity,
                          onTap: widget.onOpenCategories,
                        ),
                      ),
                      SizedBox(width: 10.0 * scale),
                      Expanded(
                        child: _QuickServiceCard(
                          scale: scale,
                          label: 'سباكة',
                          icon: ServiceBadgeType.plumbing,
                          onTap: widget.onOpenCategories,
                        ),
                      ),
                      SizedBox(width: 10.0 * scale),
                      Expanded(
                        child: _QuickServiceCard(
                          scale: scale,
                          label: 'تكييف',
                          icon: ServiceBadgeType.airConditioning,
                          onTap: widget.onOpenAcService,
                        ),
                      ),
                    ],
                  ),
                ),

                // Bottom Navigation Bar
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 64.0 * scale,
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
                          offset: Offset(0, -2.0 * scale),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _NavItem(
                          scale: scale,
                          icon: Icons.person_outline,
                          label: 'حسابي',
                          active: _navIndex == 3,
                          onTap: () => setState(() => _navIndex = 3),
                        ),
                        _NavItem(
                          scale: scale,
                          icon: Icons.chat_bubble_outline,
                          label: 'رسائل',
                          active: _navIndex == 2,
                          onTap: () => setState(() => _navIndex = 2),
                        ),
                        _NavItem(
                          scale: scale,
                          icon: Icons.mail_outline,
                          label: 'طلباتي',
                          active: _navIndex == 1,
                          onTap: () {
                            setState(() => _navIndex = 1);
                            widget.onOpenOrders?.call();
                          },
                        ),
                        _NavItem(
                          scale: scale,
                          icon: Icons.home,
                          label: 'الرئيسية',
                          active: _navIndex == 0,
                          onTap: () => setState(() => _navIndex = 0),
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

class _CheckItem extends StatelessWidget {
  const _CheckItem({
    required this.scale,
    required this.label,
  });

  final double scale;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          textDirection: TextDirection.rtl,
          style: TextStyle(
            color: const Color(0xFF1F3B3D),
            fontFamily: 'NotoKufiArabic',
            fontFamilyFallback: const ['NotoSans'],
            fontSize: 9.8 * scale,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(width: 5.0 * scale),
        Icon(
          Icons.check,
          color: const Color(0xFF0F7464),
          size: 13.0 * scale,
        ),
      ],
    );
  }
}

class _QuickServiceCard extends StatelessWidget {
  const _QuickServiceCard({
    required this.scale,
    required this.label,
    required this.icon,
    this.onTap,
  });

  final double scale;
  final String label;
  final ServiceBadgeType icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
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
              blurRadius: 6.0 * scale,
              offset: Offset(0, 2.0 * scale),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ServiceGlyphIcon(type: icon, size: 30.0 * scale),
            SizedBox(height: 8.0 * scale),
            Text(
              label,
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
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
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
    final Color color =
        active ? const Color(0xFF0F7464) : const Color(0xFF5E6B6E);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 22.0 * scale),
          SizedBox(height: 3.0 * scale),
          Text(
            label,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: color,
              fontFamily: 'NotoKufiArabic',
              fontFamilyFallback: const ['NotoSans'],
              fontSize: 9.0 * scale,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.size, required this.active});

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

