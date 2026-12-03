import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 19: Provider Profile ("ملف مقدم الخدمة")
class ProviderProfileScreen extends StatefulWidget {
  const ProviderProfileScreen({
    super.key,
    this.onBack,
    this.onContinueBooking,
  });

  final VoidCallback? onBack;
  final VoidCallback? onContinueBooking;

  @override
  State<ProviderProfileScreen> createState() => _ProviderProfileScreenState();
}

class _ProviderProfileScreenState extends State<ProviderProfileScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  int _tabIndex = 0; // 0: نبذة, 1: الخدمات, 2: التقييمات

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
                      Text(
                        'ملف مقدم الخدمة',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 14.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                // Top Provider Card
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 78.0 * yScale,
                  height: 118.0 * scale,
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
                    child: Stack(
                      children: [
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Icon(
                            Icons.favorite_border,
                            color: const Color(0xFFDC2626),
                            size: 18.0 * scale,
                          ),
                        ),
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(12.0 * scale),
                              child: Container(
                                width: 78.0 * scale,
                                height: 92.0 * scale,
                                color: const Color(0xFFE1ECE8),
                                child: Image.asset(
                                  'assets/images/handyman_reconstructed.png',
                                  fit: BoxFit.contain,
                                  alignment: Alignment.bottomCenter,
                                ),
                              ),
                            ),
                            SizedBox(width: 12.0 * scale),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'م/ أحمد السيد',
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: const Color(0xFF14191D),
                                      fontFamily: 'NotoKufiArabic',
                                      fontFamilyFallback: const ['NotoSans'],
                                      fontSize: 13.5 * scale,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: 5.0 * scale),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8.0 * scale,
                                      vertical: 3.0 * scale,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFDEF1E8),
                                      borderRadius:
                                          BorderRadius.circular(10.0 * scale),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'موثق ومعتمد',
                                          textDirection: TextDirection.rtl,
                                          style: TextStyle(
                                            color: const Color(0xFF0F7464),
                                            fontFamily: 'NotoKufiArabic',
                                            fontFamilyFallback: const [
                                              'NotoSans'
                                            ],
                                            fontSize: 8.8 * scale,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        SizedBox(width: 4.0 * scale),
                                        Icon(
                                          Icons.check_circle,
                                          color: const Color(0xFF118B56),
                                          size: 12.0 * scale,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 6.0 * scale),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          '4.9 (612 تقييم)',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          textDirection: TextDirection.rtl,
                                          style: TextStyle(
                                            color: const Color(0xFF14191D),
                                            fontFamily: 'NotoKufiArabic',
                                            fontFamilyFallback: const [
                                              'NotoSans'
                                            ],
                                            fontSize: 9.5 * scale,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 4.0 * scale),
                                      Icon(
                                        Icons.star,
                                        color: const Color(0xFFF59E0B),
                                        size: 14.0 * scale,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Segmented Tabs
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 210.0 * yScale,
                  height: 36.0 * scale,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6F8F9),
                      borderRadius: BorderRadius.circular(10.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFDCE3E5),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Row(
                      children: [
                        _TabButton(
                          scale: scale,
                          label: 'التقييمات',
                          active: _tabIndex == 2,
                          onTap: () => setState(() => _tabIndex = 2),
                        ),
                        _TabButton(
                          scale: scale,
                          label: 'الخدمات',
                          active: _tabIndex == 1,
                          onTap: () => setState(() => _tabIndex = 1),
                        ),
                        _TabButton(
                          scale: scale,
                          label: 'نبذة',
                          active: _tabIndex == 0,
                          onTap: () => setState(() => _tabIndex = 0),
                        ),
                      ],
                    ),
                  ),
                ),

                // Bio & Details
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 266.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'نبذة عن مقدم الخدمة',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 12.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 8.0 * scale),
                      Text(
                        'فني صيانة منازل بخبرة 8 سنوات في السباكة والكهرباء والصيانة العامة.',
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF4B595C),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.2 * scale,
                          height: 1.45,
                        ),
                      ),
                      SizedBox(height: 18.0 * scale),
                      _InfoRow(
                        scale: scale,
                        icon: Icons.location_on_outlined,
                        label: 'مناطق الخدمة: القاهرة والجيزة',
                      ),
                      SizedBox(height: 10.0 * scale),
                      _InfoRow(
                        scale: scale,
                        icon: Icons.access_time,
                        label: 'مدة الاستجابة: خلال 30 دقيقة',
                      ),
                      SizedBox(height: 10.0 * scale),
                      _InfoRow(
                        scale: scale,
                        icon: Icons.verified_user_outlined,
                        label: 'الضمان: حتى 3 أشهر',
                      ),
                    ],
                  ),
                ),

                // Bottom CTA: "متابعة الحجز ->"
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
                        onTap: widget.onContinueBooking,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'متابعة الحجز',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 13.5 * scale,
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
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.scale,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final double scale;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: active ? const Color(0xFF0F7464) : Colors.transparent,
            borderRadius: BorderRadius.circular(9.0 * scale),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: active ? Colors.white : const Color(0xFF4B595C),
              fontFamily: 'NotoKufiArabic',
              fontFamilyFallback: const ['NotoSans'],
              fontSize: 10.2 * scale,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.scale,
    required this.icon,
    required this.label,
  });

  final double scale;
  final IconData icon;
  final String label;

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
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: const Color(0xFF14191D),
                fontFamily: 'NotoKufiArabic',
                fontFamilyFallback: const ['NotoSans'],
                fontSize: 10.0 * scale,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: 8.0 * scale),
          Icon(icon, color: const Color(0xFF0F7464), size: 17.0 * scale),
        ],
      ),
    );
  }
}
