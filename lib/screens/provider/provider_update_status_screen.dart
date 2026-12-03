import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P11: Update Job Status ("تحديث حالة العمل")
class ProviderUpdateStatusScreen extends StatefulWidget {
  const ProviderUpdateStatusScreen({
    super.key,
    this.onBack,
    this.onUpdateStatus,
  });

  final VoidCallback? onBack;
  final VoidCallback? onUpdateStatus;

  @override
  State<ProviderUpdateStatusScreen> createState() =>
      _ProviderUpdateStatusScreenState();
}

class _ProviderUpdateStatusScreenState
    extends State<ProviderUpdateStatusScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  int _currentStep = 1; // 0: confirmed, 1: on the way, 2: in progress, 3: done, 4: awaiting review

  static const List<String> _steps = [
    'تم تأكيد العمل',
    'في الطريق للعميل',
    'جارٍ التنفيذ',
    'تم الانتهاء',
    'بانتظار تقييم العميل',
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
                      Flexible(
                        child: Text(
                          'تحديث حالة العمل',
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

                // Order ID Pill
                Positioned(
                  left: 0,
                  right: 0,
                  top: 76.0 * yScale,
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.0 * scale,
                        vertical: 4.0 * scale,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7ECEE),
                        borderRadius: BorderRadius.circular(12.0 * scale),
                      ),
                      child: Text(
                        '#HM-12873',
                        style: TextStyle(
                          color: const Color(0xFF1F4A4E),
                          fontFamily: 'NotoSans',
                          fontSize: 10.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),

                // Vertical Status Steps
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 120.0 * yScale,
                  child: Column(
                    children: List.generate(_steps.length, (i) {
                      final bool done = i < _currentStep;
                      final bool active = i == _currentStep;
                      return GestureDetector(
                        onTap: () => setState(() => _currentStep = i),
                        child: Column(
                          children: [
                            Container(
                              height: 44.0 * scale,
                              padding: EdgeInsets.symmetric(
                                horizontal: 14.0 * scale,
                              ),
                              decoration: BoxDecoration(
                                color: active
                                    ? const Color(0xFFEAF6F2)
                                    : const Color(0xFFF7F9FA),
                                borderRadius:
                                    BorderRadius.circular(12.0 * scale),
                                border: Border.all(
                                  color: active
                                      ? const Color(0xFF167F7A)
                                      : const Color(0xFFDCE3E5),
                                  width: active ? 1.4 * scale : 1.0 * scale,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Flexible(
                                    child: Text(
                                      _steps[i],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        color: active
                                            ? const Color(0xFF0F7464)
                                            : done
                                                ? const Color(0xFF14191D)
                                                : const Color(0xFF7D898D),
                                        fontFamily: 'NotoKufiArabic',
                                        fontFamilyFallback: const ['NotoSans'],
                                        fontSize: 11.2 * scale,
                                        fontWeight: active || done
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.0 * scale),
                                  Container(
                                    width: 20.0 * scale,
                                    height: 20.0 * scale,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: done
                                          ? const Color(0xFF0F7464)
                                          : Colors.transparent,
                                      border: done
                                          ? null
                                          : Border.all(
                                              color: active
                                                  ? const Color(0xFF0F7464)
                                                  : const Color(0xFFC5CFD3),
                                              width: 1.8 * scale,
                                            ),
                                    ),
                                    child: done
                                        ? Icon(
                                            Icons.check,
                                            color: Colors.white,
                                            size: 13.0 * scale,
                                          )
                                        : active
                                            ? Center(
                                                child: Container(
                                                  width: 8.0 * scale,
                                                  height: 8.0 * scale,
                                                  decoration:
                                                      const BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Color(0xFF0F7464),
                                                  ),
                                                ),
                                              )
                                            : null,
                                  ),
                                ],
                              ),
                            ),
                            if (i < _steps.length - 1)
                              SizedBox(height: 10.0 * scale),
                          ],
                        ),
                      );
                    }),
                  ),
                ),

                // Optional Notes
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 434.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'ملاحظات (اختياري)',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.5 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6.0 * scale),
                      Container(
                        height: 64.0 * scale,
                        padding: EdgeInsets.all(10.0 * scale),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F8F9),
                          borderRadius: BorderRadius.circular(11.0 * scale),
                          border: Border.all(
                            color: const Color(0xFFC9D3D7),
                            width: 1.0 * scale,
                          ),
                        ),
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: TextField(
                            maxLines: null,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              hintText: 'مثلاً: تم الوصول إلى الموقع.',
                              hintStyle: TextStyle(
                                color: const Color(0xFF8B969A),
                                fontFamily: 'NotoKufiArabic',
                                fontFamilyFallback: const ['NotoSans'],
                                fontSize: 10.0 * scale,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // CTA: "تحديث الحالة"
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
                        onTap: widget.onUpdateStatus,
                        child: Center(
                          child: Text(
                            'تحديث الحالة',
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
