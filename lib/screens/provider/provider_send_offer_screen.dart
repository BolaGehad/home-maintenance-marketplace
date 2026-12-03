import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P9: Send Final Offer ("إرسال العرض النهائي")
class ProviderSendOfferScreen extends StatefulWidget {
  const ProviderSendOfferScreen({
    super.key,
    this.onBack,
    this.onSubmitOffer,
  });

  final VoidCallback? onBack;
  final VoidCallback? onSubmitOffer;

  @override
  State<ProviderSendOfferScreen> createState() =>
      _ProviderSendOfferScreenState();
}

class _ProviderSendOfferScreenState extends State<ProviderSendOfferScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  late final TextEditingController _detailsCtrl;
  final TextEditingController _priceCtrl = TextEditingController(text: '350');

  @override
  void initState() {
    super.initState();
    _detailsCtrl = TextEditingController(
      text: 'فحص وتنظيف المكيف، معالجة\nمشكلة التبريد، واختبار الأداء.',
    );
  }

  @override
  void dispose() {
    _detailsCtrl.dispose();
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
                          'إرسال العرض النهائي',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 14.5 * scale,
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
                    'قدم عرضك النهائي للعميل\nبشكل واضح ومهني.',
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

                // Offer Details Textarea
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 134.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'تفاصيل العرض',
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
                        height: 98.0 * scale,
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
                                  controller: _detailsCtrl,
                                  maxLines: null,
                                  maxLength: 300,
                                  onChanged: (_) => setState(() {}),
                                  style: TextStyle(
                                    color: const Color(0xFF14191D),
                                    fontFamily: 'NotoKufiArabic',
                                    fontFamilyFallback: const ['NotoSans'],
                                    fontSize: 10.0 * scale,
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
                                '300/${_detailsCtrl.text.length}',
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

                // Total Cost Box
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 274.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'التكلفة الإجمالية',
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
                        height: 42.0 * scale,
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

                // Proposed Execution Time
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 356.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'موعد التنفيذ المقترح',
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
                        height: 42.0 * scale,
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              Icons.calendar_today_outlined,
                              color: const Color(0xFF1F4A4E),
                              size: 17.5 * scale,
                            ),
                            Text(
                              'غدًا، 10:00 ص',
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: const Color(0xFF14191D),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 10.8 * scale,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // AI Smart Drafting Card (Purple/Pink gradient)
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 446.0 * yScale,
                  height: 54.0 * scale,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.0 * scale),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF3E8FF), Color(0xFFFCE7F3)],
                      ),
                      borderRadius: BorderRadius.circular(12.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFE9D5FF),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          color: const Color(0xFFF59E0B),
                          size: 18.0 * scale,
                        ),
                        SizedBox(width: 8.0 * scale),
                        Flexible(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'مساعدة بالذكاء الاصطناعي',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF6B21A8),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.2 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                'صياغة عرض احترافي',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF7E22CE),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 9.2 * scale,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 8.0 * scale),
                        Icon(
                          Icons.auto_awesome,
                          color: const Color(0xFFF59E0B),
                          size: 18.0 * scale,
                        ),
                      ],
                    ),
                  ),
                ),

                // Submit Offer CTA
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
                        onTap: widget.onSubmitOffer,
                        child: Center(
                          child: Text(
                            'إرسال العرض',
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
