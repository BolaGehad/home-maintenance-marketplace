import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 17: Service Providers List ("مقدمو الخدمة")
class ProvidersListScreen extends StatefulWidget {
  const ProvidersListScreen({
    super.key,
    this.onBack,
    this.onOpenCompare,
    this.onSelectProvider,
  });

  final VoidCallback? onBack;
  final VoidCallback? onOpenCompare;
  final VoidCallback? onSelectProvider;

  @override
  State<ProvidersListScreen> createState() => _ProvidersListScreenState();
}

class _ProvidersListScreenState extends State<ProvidersListScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  final Set<int> _favorites = {};

  static const List<
      ({
        String name,
        String skills,
        String rating,
        String reviews,
        String price,
        String image,
      })> _providers = [
    (
      name: 'م/ أحمد السيد',
      skills: 'سباكة • كهرباء • صيانة عامة',
      rating: '4.9',
      reviews: '(612)',
      price: 'من 250 ج.م',
      image: 'assets/images/handyman_reconstructed.png',
    ),
    (
      name: 'م/ محمد فهمي',
      skills: 'كهرباء • تركيب • صيانة',
      rating: '4.8',
      reviews: '(431)',
      price: 'من 230 ج.م',
      image: 'assets/images/provider_bust_reconstructed.png',
    ),
    (
      name: 'م/ علي محمود',
      skills: 'سباكة • تشطيبات',
      rating: '4.7',
      reviews: '(298)',
      price: 'من 220 ج.م',
      image: 'assets/images/ahmed_avatar.jpg',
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
                      Text(
                        'مقدمو الخدمة',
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

                // Search bar
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 78.0 * yScale,
                  height: 38.0 * scale,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6F8F9),
                      borderRadius: BorderRadius.circular(11.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFD0D8DC),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'ابحث عن مقدم خدمة...',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF7D898D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 9.8 * scale,
                          ),
                        ),
                        SizedBox(width: 8.0 * scale),
                        Icon(
                          Icons.search,
                          color: const Color(0xFF1F4A4E),
                          size: 17.5 * scale,
                        ),
                      ],
                    ),
                  ),
                ),

                // Filter Chips Row
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 126.0 * yScale,
                  height: 32.0 * scale,
                  child: Row(
                    children: [
                      Expanded(
                        child: _FilterChip(
                          scale: scale,
                          label: 'تصفية',
                          icon: Icons.filter_alt_outlined,
                          highlighted: true,
                          onTap: widget.onOpenCompare,
                        ),
                      ),
                      SizedBox(width: 8.0 * scale),
                      Expanded(
                        child: _FilterChip(
                          scale: scale,
                          label: 'مقارنة',
                          icon: Icons.swap_vert,
                          highlighted: false,
                          onTap: widget.onOpenCompare,
                        ),
                      ),
                      SizedBox(width: 8.0 * scale),
                      Expanded(
                        child: _FilterChip(
                          scale: scale,
                          label: 'قرب منك',
                          icon: Icons.location_on_outlined,
                          highlighted: false,
                          onTap: widget.onOpenCompare,
                        ),
                      ),
                    ],
                  ),
                ),

                // Count
                Positioned(
                  right: 16.0 * scale,
                  top: 170.0 * yScale,
                  child: Text(
                    '26 مقدم خدمة متاح',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: const Color(0xFF4B595C),
                      fontFamily: 'NotoKufiArabic',
                      fontFamilyFallback: const ['NotoSans'],
                      fontSize: 9.8 * scale,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                // Provider Cards
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 196.0 * yScale,
                  bottom: 16.0 * yScale,
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: _providers.length,
                    separatorBuilder: (_, _) => SizedBox(height: 10.0 * scale),
                    itemBuilder: (context, index) {
                      final p = _providers[index];
                      final fav = _favorites.contains(index);
                      return GestureDetector(
                        onTap: widget.onSelectProvider,
                        child: Container(
                          padding: EdgeInsets.all(11.0 * scale),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F9FA),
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
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () => setState(() {
                                      if (fav) {
                                        _favorites.remove(index);
                                      } else {
                                        _favorites.add(index);
                                      }
                                    }),
                                    child: Icon(
                                      fav
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: fav
                                          ? const Color(0xFFDC2626)
                                          : const Color(0xFF5E6B6E),
                                      size: 18.0 * scale,
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          p.name,
                                          textDirection: TextDirection.rtl,
                                          style: TextStyle(
                                            color: const Color(0xFF14191D),
                                            fontFamily: 'NotoKufiArabic',
                                            fontFamilyFallback: const [
                                              'NotoSans'
                                            ],
                                            fontSize: 12.2 * scale,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        SizedBox(height: 2.0 * scale),
                                        Text(
                                          p.skills,
                                          textDirection: TextDirection.rtl,
                                          style: TextStyle(
                                            color: const Color(0xFF5E6B6E),
                                            fontFamily: 'NotoKufiArabic',
                                            fontFamilyFallback: const [
                                              'NotoSans'
                                            ],
                                            fontSize: 8.8 * scale,
                                          ),
                                        ),
                                        SizedBox(height: 4.0 * scale),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            Text(
                                              '${p.rating} ${p.reviews}',
                                              style: TextStyle(
                                                color: const Color(0xFF14191D),
                                                fontFamily: 'NotoSans',
                                                fontSize: 9.8 * scale,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            SizedBox(width: 3.0 * scale),
                                            Icon(
                                              Icons.star,
                                              color: const Color(0xFFF59E0B),
                                              size: 13.5 * scale,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10.0 * scale),
                                  CircleAvatar(
                                    radius: 24.0 * scale,
                                    backgroundColor: const Color(0xFFE1E7EA),
                                    backgroundImage: AssetImage(p.image),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8.0 * scale),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    p.price,
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: const Color(0xFF0F7464),
                                      fontFamily: 'NotoKufiArabic',
                                      fontFamilyFallback: const ['NotoSans'],
                                      fontSize: 10.2 * scale,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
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
                                          'معتمد',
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
                                ],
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

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.scale,
    required this.label,
    required this.icon,
    required this.highlighted,
    this.onTap,
  });

  final double scale;
  final String label;
  final IconData icon;
  final bool highlighted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: highlighted
              ? const Color(0xFFDEF1E8)
              : const Color(0xFFF6F8F9),
          borderRadius: BorderRadius.circular(9.0 * scale),
          border: Border.all(
            color: highlighted
                ? const Color(0xFFB5DDD0)
                : const Color(0xFFD0D8DC),
            width: 1.0 * scale,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: highlighted
                      ? const Color(0xFF0F7464)
                      : const Color(0xFF14191D),
                  fontFamily: 'NotoKufiArabic',
                  fontFamilyFallback: const ['NotoSans'],
                  fontSize: 9.5 * scale,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(width: 4.0 * scale),
            Icon(
              icon,
              color: highlighted
                  ? const Color(0xFF0F7464)
                  : const Color(0xFF1F4A4E),
              size: 13.5 * scale,
            ),
          ],
        ),
      ),
    );
  }
}
