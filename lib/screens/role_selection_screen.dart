import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/house_wrench_logo.dart';
import '../widgets/ios_status_bar.dart';

enum UserRole {
  customer,
  provider,
}

/// Screen 4: Role Selection ("كيف تريد استخدام التطبيق؟")
///
/// Reconstructed from `media_1796100993330_413fe76f.jpg` using the shared
/// 288x650 reference coordinate system.
class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({
    super.key,
    this.onContinue,
  });

  final ValueChanged<UserRole>? onContinue;

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  UserRole _selectedRole = UserRole.customer;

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

                // Top House-and-Wrench Logo (dark teal house + orange wrench)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 56.0 * yScale,
                  child: Center(
                    child: HouseWrenchLogo(
                      width: 56.0 * scale,
                      height: 47.0 * scale,
                      houseColor: const Color(0xFF0F7464),
                    ),
                  ),
                ),

                // Bold Arabic Headline
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 120.0 * yScale,
                  child: Text(
                    'كيف تريد استخدام\nالتطبيق؟',
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: const Color(0xFF14191D),
                      fontFamily: 'NotoKufiArabic',
                      fontFamilyFallback: const ['NotoSans'],
                      fontSize: 19.0 * scale,
                      fontWeight: FontWeight.w700,
                      height: 1.32,
                    ),
                  ),
                ),

                // Subtitle
                Positioned(
                  left: 20.0 * scale,
                  right: 20.0 * scale,
                  top: 188.0 * yScale,
                  child: Text(
                    'اختر الدور المناسب لك، ويمكنك تغييره لاحقًا\nمن الإعدادات.',
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: const Color(0xFF5E6B6E),
                      fontFamily: 'NotoKufiArabic',
                      fontFamilyFallback: const ['NotoSans'],
                      fontSize: 11.2 * scale,
                      fontWeight: FontWeight.w500,
                      height: 1.45,
                    ),
                  ),
                ),

                // Card 1: Customer ("عميل")
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 256.0 * yScale,
                  height: 116.0 * scale,
                  child: _RoleCard(
                    scale: scale,
                    selected: _selectedRole == UserRole.customer,
                    title: 'عميل',
                    description: 'أطلب خدمات الصيانة\nلمنزلك بسهولة.',
                    imageAsset:
                        'assets/images/customer_house_reconstructed.png',
                    onTap: () =>
                        setState(() => _selectedRole = UserRole.customer),
                  ),
                ),

                // Card 2: Service Provider ("مقدم خدمة (فني / شركة)")
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 386.0 * yScale,
                  height: 118.0 * scale,
                  child: _RoleCard(
                    scale: scale,
                    selected: _selectedRole == UserRole.provider,
                    title: 'مقدم خدمة\n(فني / شركة)',
                    description: 'أعرض خدماتك، واستقبل\nطلبات من عملاء قريبين.',
                    imageAsset:
                        'assets/images/provider_bust_reconstructed.png',
                    onTap: () =>
                        setState(() => _selectedRole = UserRole.provider),
                  ),
                ),

                // Primary CTA pill button: "متابعة ->"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 572.0 * yScale,
                  height: 50.0 * scale,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25.0 * scale),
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
                        borderRadius: BorderRadius.circular(25.0 * scale),
                        onTap: () => widget.onContinue?.call(_selectedRole),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'متابعة',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 14.5 * scale,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(width: 10.0 * scale),
                              Icon(
                                Icons.arrow_forward,
                                color: Colors.white,
                                size: 18.0 * scale,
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

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.scale,
    required this.selected,
    required this.title,
    required this.description,
    required this.imageAsset,
    required this.onTap,
  });

  final double scale;
  final bool selected;
  final String title;
  final String description;
  final String imageAsset;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(
          horizontal: 14.0 * scale,
          vertical: 10.0 * scale,
        ),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFEAF6F2) : const Color(0xFFFAFBFB),
          borderRadius: BorderRadius.circular(16.0 * scale),
          border: Border.all(
            color:
                selected ? const Color(0xFF167F7A) : const Color(0xFFDCE3E5),
            width: selected ? 1.5 * scale : 1.0 * scale,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0F7464)
                  .withValues(alpha: selected ? 0.08 : 0.04),
              blurRadius: 10.0 * scale,
              offset: Offset(0, 3.0 * scale),
            ),
          ],
        ),
        child: Row(
          children: [
            // Left: Selection radio / checkmark indicator
            Container(
              width: 22.0 * scale,
              height: 22.0 * scale,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    selected ? const Color(0xFF0F7464) : Colors.transparent,
                border: selected
                    ? null
                    : Border.all(
                        color: const Color(0xFFB8C2C5),
                        width: 1.4 * scale,
                      ),
              ),
              child: selected
                  ? Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 14.0 * scale,
                    )
                  : null,
            ),

            SizedBox(width: 10.0 * scale),

            // Center: RTL Title & Description
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: const Color(0xFF14191D),
                        fontFamily: 'NotoKufiArabic',
                        fontFamilyFallback: const ['NotoSans'],
                        fontSize: 13.5 * scale,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                  ),
                  SizedBox(height: 4.0 * scale),
                  Flexible(
                    child: Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                      color: const Color(0xFF5E6B6E),
                      fontFamily: 'NotoKufiArabic',
                      fontFamilyFallback: const ['NotoSans'],
                      fontSize: 9.8 * scale,
                      fontWeight: FontWeight.w500,
                      height: 1.38,
                    ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: 10.0 * scale),

            // Right: Role illustration
            SizedBox(
              width: 66.0 * scale,
              height: 76.0 * scale,
              child: Image.asset(
                imageAsset,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
