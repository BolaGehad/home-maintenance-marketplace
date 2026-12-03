import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P15: Profile & Settings ("ملفي والإعدادات")
class ProviderProfileSettingsScreen extends StatelessWidget {
  const ProviderProfileSettingsScreen({
    super.key,
    this.onBack,
    this.onOpenReviews,
    this.onLogout,
  });

  final VoidCallback? onBack;
  final VoidCallback? onOpenReviews;
  final VoidCallback? onLogout;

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
                          'ملفي والإعدادات',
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

                // Avatar + Name + Verified Badge
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 78.0 * yScale,
                  child: Column(
                    children: [
                      Container(
                        width: 68.0 * scale,
                        height: 68.0 * scale,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFDDF2EC),
                          border: Border.all(
                            color: Colors.white,
                            width: 2.0 * scale,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/handyman_reconstructed.png',
                            fit: BoxFit.cover,
                            alignment: Alignment.topCenter,
                          ),
                        ),
                      ),
                      SizedBox(height: 8.0 * scale),
                      Text(
                        'أحمد محمود علي',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 14.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'فني كهرباء وتكييف',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF5E6B6E),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.0 * scale,
                        ),
                      ),
                      SizedBox(height: 6.0 * scale),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.0 * scale,
                          vertical: 3.0 * scale,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDEF1E8),
                          borderRadius: BorderRadius.circular(12.0 * scale),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'مقدم خدمة معتمد',
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: const Color(0xFF0F7464),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 9.0 * scale,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 4.0 * scale),
                            Icon(
                              Icons.check_circle,
                              color: const Color(0xFF118B56),
                              size: 12.5 * scale,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Settings List
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 244.0 * yScale,
                  child: Container(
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
                        _SettingRow(
                          scale: scale,
                          icon: Icons.person_outline,
                          label: 'معلومات الحساب',
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _SettingRow(
                          scale: scale,
                          icon: Icons.description_outlined,
                          label: 'مستندات التحقق',
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _SettingRow(
                          scale: scale,
                          icon: Icons.notifications_none_outlined,
                          label: 'الإشعارات',
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _SettingRow(
                          scale: scale,
                          icon: Icons.star_border,
                          label: 'التقييمات وسجل الأعمال',
                          onTap: onOpenReviews,
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _SettingRow(
                          scale: scale,
                          icon: Icons.help_outline,
                          label: 'الدعم والمساعدة',
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _SettingRow(
                          scale: scale,
                          icon: Icons.logout,
                          label: 'تسجيل الخروج',
                          isDestructive: true,
                          onTap: onLogout,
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

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.scale,
    required this.icon,
    required this.label,
    this.isDestructive = false,
    this.onTap,
  });

  final double scale;
  final IconData icon;
  final String label;
  final bool isDestructive;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color c =
        isDestructive ? const Color(0xFFDC2626) : const Color(0xFF14191D);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 14.0 * scale,
          vertical: 12.0 * scale,
        ),
        child: Row(
          children: [
            Icon(
              Icons.chevron_left,
              color: isDestructive
                  ? const Color(0xFFDC2626)
                  : const Color(0xFF7D898D),
              size: 18.0 * scale,
            ),
            Expanded(
              child: Text(
                label,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: c,
                  fontFamily: 'NotoKufiArabic',
                  fontFamilyFallback: const ['NotoSans'],
                  fontSize: 11.0 * scale,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(width: 10.0 * scale),
            Icon(
              icon,
              color: isDestructive
                  ? const Color(0xFFDC2626)
                  : const Color(0xFF0F7464),
              size: 18.0 * scale,
            ),
          ],
        ),
      ),
    );
  }
}
