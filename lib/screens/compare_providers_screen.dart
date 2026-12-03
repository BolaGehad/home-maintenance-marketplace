import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 18: Compare Providers ("مقارنة مقدمي الخدمة")
class CompareProvidersScreen extends StatelessWidget {
  const CompareProvidersScreen({
    super.key,
    this.onBack,
    this.onChooseProvider,
  });

  final VoidCallback? onBack;
  final VoidCallback? onChooseProvider;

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
                          'مقارنة مقدمي الخدمة',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 13.5 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  left: 0,
                  right: 0,
                  top: 76.0 * yScale,
                  child: Text(
                    'مقارنة (3) مقدمي خدمة',
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: const Color(0xFF4B595C),
                      fontFamily: 'NotoKufiArabic',
                      fontFamilyFallback: const ['NotoSans'],
                      fontSize: 10.5 * scale,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                // Comparison Table
                Positioned(
                  left: 12.0 * scale,
                  right: 12.0 * scale,
                  top: 108.0 * yScale,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.0 * scale,
                      vertical: 12.0 * scale,
                    ),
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
                        // Avatars Row
                        Row(
                          children: [
                            _ProviderHeader(
                              scale: scale,
                              name: 'م/ علي\nمحمود',
                              image: 'assets/images/ahmed_avatar.jpg',
                            ),
                            _ProviderHeader(
                              scale: scale,
                              name: 'م/ محمد\nفهمي',
                              image:
                                  'assets/images/provider_bust_reconstructed.png',
                            ),
                            _ProviderHeader(
                              scale: scale,
                              name: 'م/ أحمد\nالسيد',
                              image: 'assets/images/handyman_reconstructed.png',
                            ),
                            SizedBox(width: 64.0 * scale),
                          ],
                        ),
                        SizedBox(height: 10.0 * scale),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _CompareRow(
                          scale: scale,
                          label: 'التقييم',
                          values: const ['4.7 ★', '4.8 ★', '4.9 ★'],
                          highlightStar: true,
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _CompareRow(
                          scale: scale,
                          label: 'عدد التقييمات',
                          values: const ['(298)', '(431)', '(612)'],
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _CompareRow(
                          scale: scale,
                          label: 'السعر التقديري',
                          values: const ['260 ج.م', '230 ج.م', '250 ج.م'],
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        _CompareRow(
                          scale: scale,
                          label: 'مدة التنفيذ',
                          values: const ['4 ساعات', '3 ساعات', '3 ساعات'],
                        ),
                        const Divider(height: 1, color: Color(0xFFE1E7EA)),
                        // Guarantee checkmarks row
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12.0 * scale),
                          child: Row(
                            children: [
                              for (int i = 0; i < 3; i++)
                                Expanded(
                                  child: Center(
                                    child: Icon(
                                      Icons.check_circle,
                                      color: const Color(0xFF118B56),
                                      size: 16.5 * scale,
                                    ),
                                  ),
                                ),
                              SizedBox(
                                width: 64.0 * scale,
                                child: Text(
                                  'ضمان',
                                  textAlign: TextAlign.right,
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: const Color(0xFF14191D),
                                    fontFamily: 'NotoKufiArabic',
                                    fontFamilyFallback: const ['NotoSans'],
                                    fontSize: 9.2 * scale,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 6.0 * scale),
                        // Choose Buttons Row
                        Row(
                          children: [
                            for (int i = 0; i < 3; i++)
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 3.0 * scale,
                                  ),
                                  child: SizedBox(
                                    height: 28.0 * scale,
                                    child: ElevatedButton(
                                      onPressed: onChooseProvider,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF0F7464),
                                        foregroundColor: Colors.white,
                                        padding: EdgeInsets.zero,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(7.0 * scale),
                                        ),
                                      ),
                                      child: Text(
                                        'اختيار',
                                        style: TextStyle(
                                          fontFamily: 'NotoKufiArabic',
                                          fontFamilyFallback: const [
                                            'NotoSans'
                                          ],
                                          fontSize: 9.2 * scale,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            SizedBox(width: 64.0 * scale),
                          ],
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

class _ProviderHeader extends StatelessWidget {
  const _ProviderHeader({
    required this.scale,
    required this.name,
    required this.image,
  });

  final double scale;
  final String name;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 17.0 * scale,
            backgroundColor: const Color(0xFFE1E7EA),
            backgroundImage: AssetImage(image),
          ),
          SizedBox(height: 4.0 * scale),
          Text(
            name,
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: const Color(0xFF14191D),
              fontFamily: 'NotoKufiArabic',
              fontFamilyFallback: const ['NotoSans'],
              fontSize: 8.5 * scale,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompareRow extends StatelessWidget {
  const _CompareRow({
    required this.scale,
    required this.label,
    required this.values,
    this.highlightStar = false,
  });

  final double scale;
  final String label;
  final List<String> values;
  final bool highlightStar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.0 * scale),
      child: Row(
        children: [
          for (final v in values)
            Expanded(
              child: Text(
                v,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: highlightStar
                      ? const Color(0xFF14191D)
                      : const Color(0xFF3E4A4D),
                  fontFamily: 'NotoKufiArabic',
                  fontFamilyFallback: const ['NotoSans'],
                  fontSize: 9.0 * scale,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          SizedBox(
            width: 64.0 * scale,
            child: Text(
              label,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: const Color(0xFF14191D),
                fontFamily: 'NotoKufiArabic',
                fontFamilyFallback: const ['NotoSans'],
                fontSize: 8.8 * scale,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
