import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 26: Rate Service ("تقييم الخدمة")
class RateServiceScreen extends StatefulWidget {
  const RateServiceScreen({
    super.key,
    this.onBack,
    this.onSubmit,
  });

  final VoidCallback? onBack;
  final VoidCallback? onSubmit;

  @override
  State<RateServiceScreen> createState() => _RateServiceScreenState();
}

class _RateServiceScreenState extends State<RateServiceScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  int _rating = 5;
  final Set<int> _selectedTags = {0, 1, 2};
  late final TextEditingController _controller;

  static const List<String> _tags = [
    'حسن التعامل',
    'الالتزام بالموعد',
    'جودة التنفيذ',
  ];

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: 'خدمة ممتازة، التزام بالموعد وجودة\nفي التنفيذ، أنصح به.',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
                        'تقييم الخدمة',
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

                // Provider Header
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 82.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'م/ أحمد السيد',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: const Color(0xFF14191D),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 13.0 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'صيانة سباكة',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: const Color(0xFF5E6B6E),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 10.0 * scale,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 10.0 * scale),
                      CircleAvatar(
                        radius: 22.0 * scale,
                        backgroundColor: const Color(0xFFE1E7EA),
                        backgroundImage: const AssetImage(
                          'assets/images/handyman_reconstructed.png',
                        ),
                      ),
                    ],
                  ),
                ),

                // Rating Question & 5 Interactive Stars
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 156.0 * yScale,
                  child: Column(
                    children: [
                      Text(
                        'ما تقييمك للخدمة؟',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 13.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 10.0 * scale),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (i) {
                          final bool filled = i < _rating;
                          return GestureDetector(
                            onTap: () => setState(() => _rating = i + 1),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 4.0 * scale,
                              ),
                              child: Icon(
                                filled ? Icons.star : Icons.star_border,
                                color: const Color(0xFFF59E0B),
                                size: 32.0 * scale,
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),

                // Review Textarea
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 244.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'شارك رأيك (اختياري)',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 11.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 8.0 * scale),
                      Container(
                        height: 112.0 * scale,
                        padding: EdgeInsets.all(10.0 * scale),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F8F9),
                          borderRadius: BorderRadius.circular(12.0 * scale),
                          border: Border.all(
                            color: const Color(0xFFC9D3D7),
                            width: 1.0 * scale,
                          ),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: Directionality(
                                textDirection: TextDirection.rtl,
                                child: TextField(
                                  controller: _controller,
                                  maxLines: null,
                                  maxLength: 500,
                                  onChanged: (_) => setState(() {}),
                                  style: TextStyle(
                                    color: const Color(0xFF14191D),
                                    fontFamily: 'NotoKufiArabic',
                                    fontFamilyFallback: const ['NotoSans'],
                                    fontSize: 10.2 * scale,
                                    height: 1.4,
                                  ),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    isDense: true,
                                    counterText: '',
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                '500/${_controller.text.length}',
                                style: TextStyle(
                                  color: const Color(0xFF6A7578),
                                  fontFamily: 'NotoSans',
                                  fontSize: 9.0 * scale,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Quick Tag Pills
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 398.0 * yScale,
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8.0 * scale,
                    runSpacing: 8.0 * scale,
                    children: List.generate(_tags.length, (i) {
                      final bool active = _selectedTags.contains(i);
                      return GestureDetector(
                        onTap: () => setState(() {
                          if (active) {
                            _selectedTags.remove(i);
                          } else {
                            _selectedTags.add(i);
                          }
                        }),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.0 * scale,
                            vertical: 6.0 * scale,
                          ),
                          decoration: BoxDecoration(
                            color: active
                                ? const Color(0xFFDEF1E8)
                                : const Color(0xFFF6F8F9),
                            borderRadius: BorderRadius.circular(16.0 * scale),
                            border: Border.all(
                              color: active
                                  ? const Color(0xFF167F7A)
                                  : const Color(0xFFD0D8DC),
                              width: 1.0 * scale,
                            ),
                          ),
                          child: Text(
                            _tags[i],
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: active
                                  ? const Color(0xFF0F7464)
                                  : const Color(0xFF4B595C),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 9.5 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),

                // Submit CTA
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
                        onTap: widget.onSubmit,
                        child: Center(
                          child: Text(
                            'إرسال التقييم',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 13.5 * scale,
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
