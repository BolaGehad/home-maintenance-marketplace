import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 12: Create Maintenance Request - Step 1 ("إنشاء طلب صيانة (1 من 5)")
///
/// Reconstructed from panel 4 of `media_1796102295203_2f408666.jpg`.
class CreateRequestStep1Screen extends StatefulWidget {
  const CreateRequestStep1Screen({
    super.key,
    this.onBack,
    this.onNext,
  });

  final VoidCallback? onBack;
  final VoidCallback? onNext;

  @override
  State<CreateRequestStep1Screen> createState() =>
      _CreateRequestStep1ScreenState();
}

class _CreateRequestStep1ScreenState extends State<CreateRequestStep1Screen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  late final TextEditingController _descController;
  String _selectedAcType = 'مكيف سبليت';
  String _selectedStartTime = 'منذ يومين تقريبًا';

  static const List<String> _acTypes = [
    'مكيف سبليت',
    'مكيف شباك',
    'مكيف مركزي',
    'مكيف صحراوي',
  ];

  static const List<String> _startTimes = [
    'اليوم',
    'منذ يومين تقريبًا',
    'منذ أسبوع',
    'أكثر من أسبوع',
  ];

  @override
  void initState() {
    super.initState();
    _descController = TextEditingController(
      text: 'المكيف لا يبرد بشكل جيد، وتوجد\nأصوات غير طبيعية عند التشغيل.',
    );
  }

  @override
  void dispose() {
    _descController.dispose();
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

                // Top Header: Back arrow (left) + Title (right)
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
                        child: Padding(
                          padding: EdgeInsets.all(4.0 * scale),
                          child: Icon(
                            Icons.arrow_back,
                            color: const Color(0xFF1F4A4E),
                            size: 20.0 * scale,
                          ),
                        ),
                      ),
                      Flexible(
                        child: Text(
                          'إنشاء طلب صيانة (1 من 5)',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 12.2 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 5-Step Progress Indicator (RTL: 1 active on right)
                Positioned(
                  left: 28.0 * scale,
                  right: 28.0 * scale,
                  top: 76.0 * yScale,
                  child: _StepProgressBar(scale: scale, activeStep: 1),
                ),

                // Section Title: "تفاصيل المشكلة" + Orange edit icon
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 114.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'تفاصيل المشكلة',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 14.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 8.0 * scale),
                      Icon(
                        Icons.edit_note_outlined,
                        color: const Color(0xFFEF9F2B),
                        size: 23.0 * scale,
                      ),
                    ],
                  ),
                ),

                // Problem Description Multiline Field
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 152.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      RichText(
                        textDirection: TextDirection.rtl,
                        text: TextSpan(
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 10.8 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                          children: const [
                            TextSpan(text: 'وصف المشكلة '),
                            TextSpan(
                              text: '*',
                              style: TextStyle(color: Color(0xFFDC2626)),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 6.0 * scale),
                      Container(
                        height: 102.0 * scale,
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
                                  controller: _descController,
                                  maxLines: null,
                                  maxLength: 100,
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
                                '100/${_descController.text.length.clamp(0, 100)}',
                                style: TextStyle(
                                  color: const Color(0xFF6A7578),
                                  fontFamily: 'NotoSans',
                                  fontSize: 9.0 * scale,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // AI Assistant Card
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 292.0 * yScale,
                  height: 62.0 * scale,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.0 * scale),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF7F4),
                      borderRadius: BorderRadius.circular(12.0 * scale),
                      border: Border.all(
                        color: const Color(0xFFC8DFD8),
                        width: 1.0 * scale,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'مساعد الذكاء الاصطناعي',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF0F7464),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.8 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 2.0 * scale),
                              Text(
                                'ساعدني في كتابة وصف أدق للمشكلة',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF4B595C),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 9.0 * scale,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10.0 * scale),
                        CustomPaint(
                          size: Size(36.0 * scale, 36.0 * scale),
                          painter: _AiRobotPainter(),
                        ),
                      ],
                    ),
                  ),
                ),

                // Dropdown 1: "ما نوع المكيف؟"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 374.0 * yScale,
                  child: _DropdownField(
                    scale: scale,
                    label: 'ما نوع المكيف؟',
                    value: _selectedAcType,
                    items: _acTypes,
                    onChanged: (v) {
                      if (v != null) setState(() => _selectedAcType = v);
                    },
                  ),
                ),

                // Dropdown 2: "متى بدأت المشكلة؟"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 454.0 * yScale,
                  child: _DropdownField(
                    scale: scale,
                    label: 'متى بدأت المشكلة؟',
                    value: _selectedStartTime,
                    items: _startTimes,
                    onChanged: (v) {
                      if (v != null) setState(() => _selectedStartTime = v);
                    },
                  ),
                ),

                // Primary CTA pill button: "التالي ->"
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
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color(0xFF0F7464).withValues(alpha: 0.22),
                          blurRadius: 12.0 * scale,
                          offset: Offset(0, 4.0 * scale),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(23.0 * scale),
                        onTap: widget.onNext,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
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

class _StepProgressBar extends StatelessWidget {
  const _StepProgressBar({
    required this.scale,
    required this.activeStep,
  });

  final double scale;
  final int activeStep;

  @override
  Widget build(BuildContext context) {
    // RTL order: 5, 4, 3, 2, 1 (1 on the right)
    final List<int> steps = [5, 4, 3, 2, 1];
    return Row(
      children: List.generate(steps.length * 2 - 1, (idx) {
        if (idx.isOdd) {
          return Expanded(
            child: Container(
              height: 1.5 * scale,
              color: const Color(0xFFC9D3D7),
            ),
          );
        }
        final int step = steps[idx ~/ 2];
        final bool active = step == activeStep;
        return Container(
          width: active ? 24.0 * scale : 18.0 * scale,
          height: active ? 24.0 * scale : 18.0 * scale,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? const Color(0xFF0F7464) : const Color(0xFFF6F8F9),
            border: active
                ? null
                : Border.all(
                    color: const Color(0xFFC5CFD3),
                    width: 1.2 * scale,
                  ),
          ),
          child: Center(
            child: Text(
              '$step',
              style: TextStyle(
                color: active ? Colors.white : const Color(0xFF7D898D),
                fontFamily: 'NotoSans',
                fontSize: active ? 11.0 * scale : 9.0 * scale,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.scale,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final double scale;
  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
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
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                isExpanded: true,
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: const Color(0xFF14191D),
                  size: 18.0 * scale,
                ),
                style: TextStyle(
                  color: const Color(0xFF14191D),
                  fontFamily: 'NotoKufiArabic',
                  fontFamilyFallback: const ['NotoSans'],
                  fontSize: 10.5 * scale,
                  fontWeight: FontWeight.w600,
                ),
                items: items
                    .map(
                      (e) => DropdownMenuItem<String>(
                        value: e,
                        alignment: Alignment.centerRight,
                        child: Text(e, textDirection: TextDirection.rtl),
                      ),
                    )
                    .toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AiRobotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 36.0;
    final double sy = size.height / 36.0;
    canvas.save();
    canvas.scale(sx, sy);

    // Orange/gold sparkles above robot
    final Paint spark = Paint()..color = const Color(0xFFF59E0B);
    canvas.drawCircle(const Offset(10, 8), 2.2, spark);
    canvas.drawCircle(const Offset(18, 5), 2.8, spark);
    canvas.drawCircle(const Offset(26, 8), 2.0, spark);

    // Robot head
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(6, 13, 24, 17),
        const Radius.circular(6),
      ),
      Paint()..color = const Color(0xFF0F7464),
    );
    // Side ears
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(3.5, 18, 3, 7),
        const Radius.circular(1.5),
      ),
      Paint()..color = const Color(0xFF167F7A),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(29.5, 18, 3, 7),
        const Radius.circular(1.5),
      ),
      Paint()..color = const Color(0xFF167F7A),
    );
    // Eyes
    canvas.drawCircle(const Offset(13.5, 20.5), 2.1, Paint()..color = Colors.white);
    canvas.drawCircle(const Offset(22.5, 20.5), 2.1, Paint()..color = Colors.white);
    // Smile
    canvas.drawArc(
      const Rect.fromLTWH(13.5, 22, 9, 4.5),
      0.1,
      math.pi - 0.2,
      false,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

