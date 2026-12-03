import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/auth_input_field.dart';
import '../widgets/house_wrench_logo.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/social_auth_button.dart';

/// Screen 5: Login ("مرحبًا بعودتك")
///
/// Reconstructed from panel 5 of `media_1796101411852_85d1fff1.jpg`.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.onBack,
    this.onForgotPassword,
    this.onSignUp,
    this.onLogin,
  });

  final VoidCallback? onBack;
  final VoidCallback? onForgotPassword;
  final VoidCallback? onSignUp;
  final VoidCallback? onLogin;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  bool _rememberMe = true;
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
                        'مرحبًا بعودتك',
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
                        'سجّل دخولك للمتابعة والاستفادة\nمن جميع الخدمات.',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: const Color(0xFF5E6B6E),
                          fontFamily: 'NotoKufiArabic',
                          fontFamilyFallback: const ['NotoSans'],
                          fontSize: 10.8 * scale,
                          fontWeight: FontWeight.w500,
                          height: 1.42,
                        ),
                      ),
                    ],
                  ),
                ),

                // Form inputs + options
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 176.0 * yScale,
                  child: Column(
                    children: [
                      AuthInputField(
                        scale: scale,
                        label: 'البريد الإلكتروني أو رقم الجوال',
                        hintText: 'أدخل بريدك الإلكتروني أو رقم الجوال',
                        icon: Icons.mail_outline,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 14.0 * scale),
                      AuthInputField(
                        scale: scale,
                        label: 'كلمة المرور',
                        hintText: 'أدخل كلمة المرور',
                        icon: Icons.lock_outline,
                        obscureText: _obscurePassword,
                        trailingIcon: _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        onTrailingTap: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                      SizedBox(height: 10.0 * scale),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: GestureDetector(
                              onTap: widget.onForgotPassword,
                              child: Text(
                                'نسيت كلمة المرور؟',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: const Color(0xFF0F7464),
                                  fontFamily: 'NotoKufiArabic',
                                  fontFamilyFallback: const ['NotoSans'],
                                  fontSize: 10.0 * scale,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                  decorationColor: const Color(0xFF0F7464),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 8.0 * scale),
                          GestureDetector(
                            onTap: () =>
                                setState(() => _rememberMe = !_rememberMe),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'تذكرني',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: const Color(0xFF3E4A4D),
                                    fontFamily: 'NotoKufiArabic',
                                    fontFamilyFallback: const ['NotoSans'],
                                    fontSize: 10.2 * scale,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(width: 6.0 * scale),
                                Container(
                                  width: 15.0 * scale,
                                  height: 15.0 * scale,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.circular(3.5 * scale),
                                    border: Border.all(
                                      color: const Color(0xFF5E6B6E),
                                      width: 1.2 * scale,
                                    ),
                                  ),
                                  child: _rememberMe
                                      ? Icon(
                                          Icons.check,
                                          size: 11.5 * scale,
                                          color: const Color(0xFF1F4A4E),
                                        )
                                      : null,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Primary CTA pill button: "تسجيل الدخول"
                Positioned(
                  left: 14.0 * scale,
                  right: 14.0 * scale,
                  top: 392.0 * yScale,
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
                        onTap: widget.onLogin,
                        child: Center(
                          child: Text(
                            'تسجيل الدخول',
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

                // Divider "أو"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 454.0 * yScale,
                  child: Row(
                    children: [
                      const Expanded(
                        child: Divider(
                          color: Color(0xFFD0D8DC),
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.0 * scale),
                        child: Text(
                          'أو',
                          style: TextStyle(
                            color: const Color(0xFF5E6B6E),
                            fontFamily: 'NotoKufiArabic',
                            fontFamilyFallback: const ['NotoSans'],
                            fontSize: 10.5 * scale,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const Expanded(
                        child: Divider(
                          color: Color(0xFFD0D8DC),
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),
                ),

                // Social buttons: Apple & Google
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 484.0 * yScale,
                  child: Column(
                    children: [
                      SocialAuthButton(
                        scale: scale,
                        provider: SocialProvider.apple,
                        onTap: widget.onLogin,
                      ),
                      SizedBox(height: 10.0 * scale),
                      SocialAuthButton(
                        scale: scale,
                        provider: SocialProvider.google,
                        onTap: widget.onLogin,
                      ),
                    ],
                  ),
                ),

                // Footer: "ليس لديك حساب؟ إنشاء حساب"
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 594.0 * yScale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: widget.onSignUp,
                        child: Text(
                          'إنشاء حساب',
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
                      SizedBox(width: 4.0 * scale),
                      Flexible(
                        child: Text(
                          'ليس لديك حساب؟',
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
