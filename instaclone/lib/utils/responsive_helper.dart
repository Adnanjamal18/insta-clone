import 'package:flutter/material.dart';

class ResponsiveHelper {
  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;
  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  // Base width is standard mobile width (e.g., iPhone 11/12/13/14)
  static const double _baseWidth = 390.0;

  static double getScale(BuildContext context) {
    double width = screenWidth(context);
    // Cap scaling for tablets/web to not look comically large
    if (width > 600) width = 600;
    return width / _baseWidth;
  }

  static double scaleV(BuildContext context, double value) =>
      value * getScale(context);

  static EdgeInsetsGeometry symetric(
    BuildContext context, {
    double h = 0,
    double v = 0,
  }) {
    return EdgeInsets.symmetric(
      horizontal: scaleV(context, h),
      vertical: scaleV(context, v),
    );
  }

  static EdgeInsetsGeometry all(BuildContext context, double value) {
    return EdgeInsets.all(scaleV(context, value));
  }
}
