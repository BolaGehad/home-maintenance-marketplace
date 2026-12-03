import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../widgets/ios_status_bar.dart';

/// Provider P1: Account Setup - Basic Info ("إعداد الحساب (المعلومات الأساسية)")
class ProviderSetupStep1Screen extends StatefulWidget {
  const ProviderSetupStep1Screen({
    super.key,
    this.onBack,
    this.onNext,
  });

  final VoidCallback? onBack;
  final VoidCallback? onNext;

  @override
  State<ProviderSetupStep1Screen> createState() =>
      _ProviderSetupStep1ScreenState();
}

class _ProviderSetupStep1ScreenState extends State<ProviderSetupStep1Screen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  final TextEditingController _nameCtrl =
      TextEditingController(text: 'أحمد محمود علي');
  final TextEditingController _phoneCtrl =
      TextEditingController(text: '05XXXXXXXX');
  String _specialty = 'فني كهرباء';

  static const List<String> _specialties = [
    'فني كهرباء',
    'فني تكييف',
    'فني سباكة',
    'صيانة عامة',
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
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
                          'إعداد الحساب\n(المعلومات الأساسية)',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF14191D),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 12.5 * scale,
                            fontWeight: FontWeight.w700,
                            height: 1.25,
                          ),
                        ),
                      ),
                      SizedBox(width: 20.0 * scale),
                    ],
                  ),
                ),

                // 3-step stepper (RTL: 3 - 2 - 1)
                Positioned(
                  left: 40.0 * scale,
                  right: 40.0 * scale,
                  top: 90.0 * yScale,
                  child: _ProviderStepBar(scale: scale, activeStep: 1),
                ),

                // Avatar with camera badge
                Positioned(
                  left: 0,
                  right: 0,
                  top: 132.0 * yScale,
                  child: Center(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 78.0 * scale,
                          height: 78.0 * scale,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFFDDF2EC),
                            border: Border.all(
                              color: Colors.white,
                              width: 2.0 * scale,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.06),
                                blurRadius: 8.0 * scale,
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/handyman_reconstructed.png',
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 24.0 * scale,
                            height: 24.0 * scale,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFF0F7464),
                              border: Border.all(
                                color: Colors.white,
                                width: 1.5 * scale,
                              ),
                            ),
                            child: Icon(
                              Icons.camera_alt_outlined,
                              color: Colors.white,
                              size: 13.0 * scale,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Form Fields
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 234.0 * yScale,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _LabeledBox(
                        scale: scale,
                        label: 'الاسم الكامل *',
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: TextField(
                            controller: _nameCtrl,
                            style: TextStyle(
                              color: const Color(0xFF14191D),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 10.5 * scale,
                              fontWeight: FontWeight.w600,
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 14.0 * scale),
                      _LabeledBox(
                        scale: scale,
                        label: 'التخصص الرئيسي *',
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _specialty,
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
                              items: _specialties
                                  .map(
                                    (e) => DropdownMenuItem<String>(
                                      value: e,
                                      alignment: Alignment.centerRight,
                                      child: Text(e, textDirection: TextDirection.rtl),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) setState(() => _specialty = v);
                              },
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 14.0 * scale),
                      _LabeledBox(
                        scale: scale,
                        label: 'رقم الجوال *',
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: TextField(
                            controller: _phoneCtrl,
                            keyboardType: TextInputType.phone,
                            style: TextStyle(
                              color: const Color(0xFF14191D),
                              fontFamily: 'NotoSans',
                              fontSize: 11.0 * scale,
                              fontWeight: FontWeight.w600,
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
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

class _ProviderStepBar extends StatelessWidget {
  const _ProviderStepBar({required this.scale, required this.activeStep});

  final double scale;
  final int activeStep;

  @override
  Widget build(BuildContext context) {
    final List<int> steps = [3, 2, 1];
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
          width: active ? 24.0 * scale : 19.0 * scale,
          height: active ? 24.0 * scale : 19.0 * scale,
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
                fontSize: active ? 11.0 * scale : 9.2 * scale,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _LabeledBox extends StatelessWidget {
  const _LabeledBox({
    required this.scale,
    required this.label,
    required this.child,
  });

  final double scale;
  final String label;
  final Widget child;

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
            fontSize: 10.5 * scale,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 6.0 * scale),
        Container(
          height: 42.0 * scale,
          padding: EdgeInsets.symmetric(horizontal: 12.0 * scale),
          alignment: Alignment.centerRight,
          decoration: BoxDecoration(
            color: const Color(0xFFF6F8F9),
            borderRadius: BorderRadius.circular(11.0 * scale),
            border: Border.all(
              color: const Color(0xFFC9D3D7),
              width: 1.0 * scale,
            ),
          ),
          child: child,
        ),
      ],
    );
  }
}
