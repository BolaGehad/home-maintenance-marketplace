import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P14: Reviews & Work History ("التقييمات وسجل الأعمال")
class ProviderReviewsScreen extends StatefulWidget {
  const ProviderReviewsScreen({
    super.key,
    this.onBack,
  });

  final VoidCallback? onBack;

  @override
  State<ProviderReviewsScreen> createState() => _ProviderReviewsScreenState();
}

class _ProviderReviewsScreenState extends State<ProviderReviewsScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  int _tab = 0; // 0: التقييمات (214), 1: سجل الأعمال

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
                          'التقييمات وسجل الأعمال',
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
                      SizedBox(width: 20.0 * scale),
                    ],
                  ),
                ),

                // Overall Rating & Bars
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 76.0 * yScale,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '4.8',
                            style: TextStyle(
                              color: const Color(0xFF14191D),
                              fontFamily: 'NotoSans',
                              fontSize: 22.0 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 6.0 * scale),
                          Icon(
                            Icons.star,
                            color: const Color(0xFFF59E0B),
                            size: 22.0 * scale,
                          ),
                        ],
                      ),
                      Text(
                        '(214 تقييمًا)',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF5E6B6E),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 9.8 * scale,
                        ),
                      ),
                      SizedBox(height: 10.0 * scale),
                      _RatingBar(scale: scale, stars: 5, pct: '78%', val: 0.78),
                      _RatingBar(scale: scale, stars: 4, pct: '14%', val: 0.14),
                      _RatingBar(scale: scale, stars: 3, pct: '3%', val: 0.03),
                      _RatingBar(scale: scale, stars: 2, pct: '2%', val: 0.02),
                      _RatingBar(scale: scale, stars: 1, pct: '1%', val: 0.01),
                    ],
                  ),
                ),

                // Tabs
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 254.0 * yScale,
                  height: 34.0 * scale,
                  child: Container(
                    padding: EdgeInsets.all(3.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7ECEE),
                      borderRadius: BorderRadius.circular(17.0 * scale),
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
                                    BorderRadius.circular(14.0 * scale),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'سجل الأعمال',
                                style: TextStyle(
                                  color: _tab == 1
                                      ? Colors.white
                                      : const Color(0xFF4B595C),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.0 * scale,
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
                                    BorderRadius.circular(14.0 * scale),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'التقييمات (214)',
                                style: TextStyle(
                                  color: _tab == 0
                                      ? Colors.white
                                      : const Color(0xFF4B595C),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.0 * scale,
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

                // Reviews Cards
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 302.0 * yScale,
                  child: Column(
                    children: [
                      _ReviewCard(
                        scale: scale,
                        name: 'عبدالله الشمري',
                        date: 'منذ يومين',
                        comment:
                            'خدمة ممتازة، التزم بالموعد والعمل كان احترافيًا جدًا.',
                      ),
                      SizedBox(height: 10.0 * scale),
                      _ReviewCard(
                        scale: scale,
                        name: 'نورة القحطاني',
                        date: 'منذ 5 أيام',
                        comment:
                            'سرعة في الاستجابة وجودة عالية في التنفيذ، أنصح به.',
                      ),
                    ],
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

class _RatingBar extends StatelessWidget {
  const _RatingBar({
    required this.scale,
    required this.stars,
    required this.pct,
    required this.val,
  });

  final double scale;
  final int stars;
  final String pct;
  final double val;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.5 * scale),
      child: Row(
        children: [
          SizedBox(
            width: 30.0 * scale,
            child: Text(
              pct,
              style: TextStyle(
                color: const Color(0xFF4B595C),
                fontFamily: 'NotoSans',
                fontSize: 9.0 * scale,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4.0 * scale),
              child: LinearProgressIndicator(
                value: val,
                minHeight: 6.0 * scale,
                backgroundColor: const Color(0xFFE1E7EA),
                valueColor: const AlwaysStoppedAnimation(Color(0xFFF59E0B)),
              ),
            ),
          ),
          SizedBox(width: 8.0 * scale),
          Text(
            '$stars ★',
            style: TextStyle(
              color: const Color(0xFF14191D),
              fontFamily: 'NotoSans',
              fontSize: 9.2 * scale,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.scale,
    required this.name,
    required this.date,
    required this.comment,
  });

  final double scale;
  final String name;
  final String date;
  final String comment;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.0 * scale),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FA),
        borderRadius: BorderRadius.circular(14.0 * scale),
        border: Border.all(
          color: const Color(0xFFDCE3E5),
          width: 1.0 * scale,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    '5.0',
                    style: TextStyle(
                      color: const Color(0xFF14191D),
                      fontFamily: 'NotoSans',
                      fontSize: 9.5 * scale,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 2.0 * scale),
                  Icon(
                    Icons.star,
                    color: const Color(0xFFF59E0B),
                    size: 13.0 * scale,
                  ),
                ],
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
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: const Color(0xFF14191D),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 10.5 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            date,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: const Color(0xFF7D898D),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 8.5 * scale,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.0 * scale),
                    CircleAvatar(
                      radius: 14.0 * scale,
                      backgroundColor: const Color(0xFFDDF2EC),
                      child: Icon(
                        Icons.person,
                        color: const Color(0xFF0F7464),
                        size: 16.0 * scale,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 8.0 * scale),
          Text(
            comment,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: const Color(0xFF3E4A4D),
              fontFamily: 'NotoKufiArabic',
              fontFamilyFallback: const ['NotoSans'],
              fontSize: 9.8 * scale,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
