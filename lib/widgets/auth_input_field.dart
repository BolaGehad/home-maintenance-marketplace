import 'package:flutter/material.dart';

/// Shared RTL rounded text input field matching Screens 5, 6, and 8.
class AuthInputField extends StatelessWidget {
  const AuthInputField({
    super.key,
    required this.scale,
    required this.label,
    required this.hintText,
    required this.icon,
    this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.trailingIcon,
    this.onTrailingTap,
    this.helperText,
  });

  final double scale;
  final String label;
  final String hintText;
  final IconData icon;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final IconData? trailingIcon;
  final VoidCallback? onTrailingTap;
  final String? helperText;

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
        SizedBox(height: 5.0 * scale),
        Container(
          height: 42.0 * scale,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F6F7),
            borderRadius: BorderRadius.circular(11.0 * scale),
            border: Border.all(
              color: const Color(0xFFD0D8DC),
              width: 1.0 * scale,
            ),
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextField(
              controller: controller,
              obscureText: obscureText,
              keyboardType: keyboardType,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: const Color(0xFF14191D),
                fontFamily: 'NotoKufiArabic',
                fontFamilyFallback: const ['NotoSans'],
                fontSize: 10.5 * scale,
              ),
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 10.0 * scale,
                  vertical: 11.0 * scale,
                ),
                hintText: hintText,
                hintStyle: TextStyle(
                  color: const Color(0xFF8B969A),
                  fontFamily: 'NotoKufiArabic',
                  fontFamilyFallback: const ['NotoSans'],
                  fontSize: 10.0 * scale,
                  fontWeight: FontWeight.w400,
                ),
                prefixIcon: Icon(
                  icon,
                  color: const Color(0xFF5E6B6E),
                  size: 16.5 * scale,
                ),
                suffixIcon: trailingIcon != null
                    ? GestureDetector(
                        onTap: onTrailingTap,
                        child: Icon(
                          trailingIcon,
                          color: const Color(0xFF5E6B6E),
                          size: 16.5 * scale,
                        ),
                      )
                    : null,
              ),
            ),
          ),
        ),
        if (helperText != null) ...[
          SizedBox(height: 4.0 * scale),
          Text(
            helperText!,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: const Color(0xFF6A7578),
              fontFamily: 'NotoKufiArabic',
              fontFamilyFallback: const ['NotoSans'],
              fontSize: 8.8 * scale,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}
