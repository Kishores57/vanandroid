import 'package:flutter/material.dart';

/// Responsive utility class for mobile-first design.
/// Provides scaling helpers and breakpoint detection.
class ResponsiveUtils {
  static const double mobileMaxWidth = 430.0;
  static const double mobileMinWidth = 320.0;
  static const double designWidth = 393.0; // iPhone 14 Pro width as base

  /// Returns true if the device width is within mobile range.
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width <= mobileMaxWidth;
  }

  /// Returns the screen width.
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Returns the screen height.
  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Returns dynamic horizontal padding based on screen width.
  static double horizontalPadding(BuildContext context) {
    final width = screenWidth(context);
    if (width <= 360) return 16.0;
    if (width <= 400) return 20.0;
    return 24.0;
  }

  /// Returns a scale factor for fonts/icons relative to the design width.
  static double scaleFactor(BuildContext context) {
    final width = screenWidth(context).clamp(mobileMinWidth, mobileMaxWidth);
    return width / designWidth;
  }

  /// Returns scaled value based on screen width.
  static double scaled(BuildContext context, double value) {
    return value * scaleFactor(context);
  }

  /// Returns the status bar height.
  static double statusBarHeight(BuildContext context) {
    return MediaQuery.of(context).padding.top;
  }

  /// Returns the bottom safe area height.
  static double bottomSafeArea(BuildContext context) {
    return MediaQuery.of(context).padding.bottom;
  }
}
