import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/auth_input_field.dart';
import '../widgets/house_wrench_logo.dart';
import '../widgets/ios_status_bar.dart';

/// Screen 6: Sign Up ("إنشاء حساب جديد")
///
/// Reconstructed from panel 6 of `media_1796101411852_85d1fff1.jpg`.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({
    super.key,
    this.onBack,
    this.onCreateAccount,
    this.onSignIn,
  });

  final VoidCallback? onBack;
  final VoidCallback? onCreateAccount;
  final VoidCallback? onSignIn;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  bool _obscurePassword = true;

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

                // Top-left back arrow
                Positioned(
                  left: 16.0 * scale,
                  top: 42.0 * yScale,
                  child: GestureDetector(
                    onTap: widget.onBack ?? () => Navigator.of(context).maybePop(),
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
                ),

                // Top House-and-Wrench Logo
                Positioned(
                  left: 0,
                  right: 0,
                  top: 42.0 * yScale,
                  child: Center(
                    child: HouseWrenchLogo(
                      width: 48.0 * scale,
                      height: 40.0 * scale,
                      houseColor: const Color(0xFF0F7464),
                    ),
                  ),
                ),

                // Title & Subtitle
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 94.0 * yScale,
                  child: Column(
                    children: [
                      Text(
                        'إنشاء حساب جديد',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF14191D),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 19.0 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6.0 * scale),
                      Text(
                        'انضم الآن إلى سوق صيانة المنازل\nواستمتع بخدمات موثوقة.',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF5E6B6E),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.6 * scale,
                          fontWeight: FontWeight.w500,
                          height: 1.42,
                        ),
                      ),
                    ],
                  ),
                ),

                // 4 Form Fields
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 170.0 * yScale,
                  child: Column(
                    children: [
                      AuthInputField(
                        scale: scale,
                        label: 'الاسم الكامل',
                        hintText: 'أدخل اسمك الكامل',
                        icon: Icons.person_outline,
                      ),
                      SizedBox(height: 11.0 * scale),
                      AuthInputField(
                        scale: scale,
                        label: 'رقم الجوال',
                        hintText: '05XXXXXXXX',
                        icon: Icons.smartphone_outlined,
                        keyboardType: TextInputType.phone,
                      ),
                      SizedBox(height: 11.0 * scale),
                      AuthInputField(
                        scale: scale,
                        label: 'البريد الإلكتروني (اختياري)',
                        hintText: 'أدخل بريدك الإلكتروني',
                        icon: Icons.mail_outline,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 11.0 * scale),
                      AuthInputField(
                        scale: scale,
                        label: 'كلمة المرور',
                        hintText: 'أنشئ كلمة مرور قوية',
                        icon: Icons.lock_outline,
                        obscureText: _obscurePassword,
                        trailingIcon: _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        onTrailingTap: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                        helperText: '8 أحرف على الأقل، وتحتوي على حرف ورقم.',
                      ),
                    ],
                  ),
                ),

                // Primary CTA pill button: "إنشاء حساب"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 528.0 * yScale,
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
                        onTap: widget.onCreateAccount,
                        child: Center(
                          child: Text(
                            'إنشاء حساب',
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

                // Footer: "لديك حساب بالفعل؟ تسجيل الدخول"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 590.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: GestureDetector(
                          onTap: widget.onSignIn ??
                              () => Navigator.of(context).maybePop(),
                          child: Text(
                            'تسجيل الدخول',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: const Color(0xFF0F7464),
                              fontFamily: 'NotoKufiArabic',
                              fontFamilyFallback: const ['NotoSans'],
                              fontSize: 10.5 * scale,
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.underline,
                              decorationColor: const Color(0xFF0F7464),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 4.0 * scale),
                      Flexible(
                        child: Text(
                          'لديك حساب بالفعل؟',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: const Color(0xFF5E6B6E),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 10.5 * scale,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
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
