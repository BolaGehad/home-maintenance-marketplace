import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P2: Services & Pricing ("الخدمات والأسعار")
class ProviderServicesStep2Screen extends StatefulWidget {
  const ProviderServicesStep2Screen({
    super.key,
    this.onBack,
    this.onNext,
  });

  final VoidCallback? onBack;
  final VoidCallback? onNext;

  @override
  State<ProviderServicesStep2Screen> createState() =>
      _ProviderServicesStep2ScreenState();
}

class _ProviderServicesStep2ScreenState
    extends State<ProviderServicesStep2Screen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  final Set<int> _selected = {0, 2};
  final TextEditingController _priceCtrl = TextEditingController(text: '250');

  static const List<String> _services = [
    'خدمات الكهرباء',
    'خدمات السباكة',
    'خدمات التكييف',
    'الدهان',
    'الصيانة العامة',
  ];

  @override
  void dispose() {
    _priceCtrl.dispose();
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
                      Flexible(
                        child: Text(
                          'الخدمات والأسعار',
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

                Positioned(
                  left: 24.0 * scale,
                  right: 24.0 * scale,
                  top: 76.0 * yScale,
                  child: Text(
                    'اختر الخدمات التي تقدمها وحدد\nأسعارها الأساسية.',
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: const Color(0xFF5E6B6E),
                      fontFamily: 'NotoKufiArabic',
                      fontFamilyFallback: const ['NotoSans'],
                      fontSize: 10.2 * scale,
                      height: 1.4,
                    ),
                  ),
                ),

                // Services Checklist
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 132.0 * yScale,
                  child: Column(
                    children: List.generate(_services.length, (i) {
                      final bool checked = _selected.contains(i);
                      return Padding(
                        padding: EdgeInsets.only(bottom: 10.0 * scale),
                        child: GestureDetector(
                          onTap: () => setState(() {
                            if (checked) {
                              _selected.remove(i);
                            } else {
                              _selected.add(i);
                            }
                          }),
                          child: Container(
                            height: 44.0 * scale,
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.0 * scale,
                            ),
                            decoration: BoxDecoration(
                              color: checked
                                  ? const Color(0xFFEAF6F2)
                                  : const Color(0xFFF6F8F9),
                              borderRadius:
                                  BorderRadius.circular(11.0 * scale),
                              border: Border.all(
                                color: checked
                                    ? const Color(0xFF167F7A)
                                    : const Color(0xFFD0D8DC),
                                width: checked ? 1.3 * scale : 1.0 * scale,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  Icons.edit_outlined,
                                  color: checked
                                      ? const Color(0xFF0F7464)
                                      : const Color(0xFF9AA5A8),
                                  size: 16.0 * scale,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      _services[i],
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        color: const Color(0xFF14191D),
                                        fontFamily: 'NotoKufiArabic',
                                        fontFamilyFallback: const ['NotoSans'],
                                        fontSize: 11.0 * scale,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(width: 10.0 * scale),
                                    Container(
                                      width: 20.0 * scale,
                                      height: 20.0 * scale,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(5.0 * scale),
                                        color: checked
                                            ? const Color(0xFF0F7464)
                                            : Colors.transparent,
                                        border: checked
                                            ? null
                                            : Border.all(
                                                color: const Color(0xFFB0BAC0),
                                                width: 1.3 * scale,
                                              ),
                                      ),
                                      child: checked
                                          ? Icon(
                                              Icons.check,
                                              color: Colors.white,
                                              size: 13.5 * scale,
                                            )
                                          : null,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),

                // Base Price Box
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 432.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'السعر الأساسي للخدمة',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.8 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6.0 * scale),
                      Container(
                        height: 44.0 * scale,
                        padding: EdgeInsets.symmetric(horizontal: 12.0 * scale),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F8F9),
                          borderRadius: BorderRadius.circular(11.0 * scale),
                          border: Border.all(
                            color: const Color(0xFFC9D3D7),
                            width: 1.0 * scale,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.0 * scale,
                                vertical: 4.0 * scale,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE7ECEE),
                                borderRadius:
                                    BorderRadius.circular(6.0 * scale),
                              ),
                              child: Text(
                                'ريال',
                                style: TextStyle(
                                  color: const Color(0xFF14191D),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.0 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            SizedBox(width: 12.0 * scale),
                            Expanded(
                              child: TextField(
                                controller: _priceCtrl,
                                keyboardType: TextInputType.number,
                                style: TextStyle(
                                  color: const Color(0xFF14191D),
                                  fontFamily: 'NotoSans',
                                  fontSize: 13.0 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // CTA: "التالي"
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
                        onTap: widget.onNext,
                        child: Center(
                          child: Text(
                            'التالي',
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
