import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/house_wrench_logo.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/splash_loading_indicator.dart';

/// Screen 1: Splash Screen
///
/// Reconstructed from `media_1796097811638_61f19e44.jpg` using a 288x650
/// reference coordinate system so all proportions, typography, and positions
/// scale accurately across viewports.
class SplashScreen extends StatelessWidget {
  const SplashScreen({
    super.key,
    this.houseImageProvider,
  });

  /// Optional verified original modern house photograph provider.
  /// Left null when the exact original asset is unavailable.
  final ImageProvider? houseImageProvider;

  static const double _refWidth = 288.0;
  static const double _refHeight = 650.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.of(context).pushNamed('/onboarding'),
        child: LayoutBuilder(
        builder: (context, constraints) {
          final double w = constraints.maxWidth;
          final double h = constraints.maxHeight;
          final double scale = math.min(w / _refWidth, h / _refHeight).clamp(0.5, 4.0);
          final double yScale = h / _refHeight;

          return Container(
            width: w,
            height: h,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0D636D),
                  Color(0xFF10636D),
                  Color(0xFF1E727C),
                  Color(0xFF358694),
                  Color(0xFF4D92A2),
                ],
                stops: [0.0, 0.30, 0.55, 0.75, 1.0],
              ),
            ),
            child: Stack(
              children: [
                // Bottom house photograph region (y = 470..650 in 288x650 space)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 470.0 * yScale,
                  bottom: 0,
                  child: _BottomHouseRegion(
                    scale: scale,
                    imageProvider: houseImageProvider,
                  ),
                ),

                // Top iOS Status Bar (9:41 + signal/wifi/battery)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 8.0 * yScale,
                  child: IosStatusBar(scale: scale),
                ),

                // House-and-wrench logo (y = 137..213, w = 90, h = 76)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 137.0 * yScale,
                  child: Center(
                    child: HouseWrenchLogo(
                      width: 90.0 * scale,
                      height: 76.0 * scale,
                    ),
                  ),
                ),

                // English Title: "Home Maintenance\nMarketplace" (y = 232..288)
                Positioned(
                  left: 12.0 * scale,
                  right: 12.0 * scale,
                  top: 230.0 * yScale,
                  child: Text(
                    'Home Maintenance\nMarketplace',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'NotoSans',
                      fontSize: 19.0 * scale,
                      fontWeight: FontWeight.w700,
                      height: 1.28,
                      letterSpacing: -0.2 * scale,
                    ),
                  ),
                ),

                // Arabic Subtitle: "سوق صيانة المنازل" (y = 302..322)
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 300.0 * yScale,
                  child: Text(
                    'سوق صيانة المنازل',
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'NotoKufiArabic',
                      fontFamilyFallback: const ['NotoSans'],
                      fontSize: 15.0 * scale,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                ),

                // Circular loading indicator (y = 360..394, size = 34)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 360.0 * yScale,
                  child: Center(
                    child: SplashLoadingIndicator(
                      size: 34.0 * scale,
                    ),
                  ),
                ),

                // Arabic loading text: "جار التحضير ..." (y = 413..431)
                Positioned(
                  left: 16.0 * scale,
                  right: 16.0 * scale,
                  top: 413.0 * yScale,
                  child: Text(
                    'جار التحضير ...',
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.92),
                      fontFamily: 'NotoKufiArabic',
                      fontFamilyFallback: const ['NotoSans'],
                      fontSize: 11.2 * scale,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        ),
      ),
    );
  }
}

class _BottomHouseRegion extends StatelessWidget {
  const _BottomHouseRegion({
    required this.scale,
    this.imageProvider,
  });

  final double scale;
  final ImageProvider? imageProvider;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (imageProvider != null)
          Image(
            image: imageProvider!,
            fit: BoxFit.cover,
            alignment: Alignment.bottomCenter,
          )
        else
          // Unresolved original asset slot (no substituted or cropped image used)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF4D92A2).withValues(alpha: 0.0),
                  const Color(0xFF235963).withValues(alpha: 0.55),
                ],
              ),
            ),
            alignment: Alignment.center,
            padding: EdgeInsets.only(top: 36.0 * scale),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.home_outlined,
                  color: Colors.white.withValues(alpha: 0.35),
                  size: 32.0 * scale,
                ),
                SizedBox(height: 6.0 * scale),
                Text(
                  'Original modern house photo pending',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.45),
                    fontFamily: 'NotoSans',
                    fontSize: 9.5 * scale,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

        // Smooth top fade-in mask blending the teal background into the bottom image
        if (imageProvider != null)
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: 52.0 * scale,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF438D9C),
                    Color(0x00438D9C),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
