import 'package:flutter/widgets.dart';

/// Responsive helper for screen layouts.
class ResponsiveLayout {
  static bool isWeb(BuildContext context) => MediaQuery.of(context).size.width >= 1000;
  static bool isTablet(BuildContext context) => MediaQuery.of(context).size.width >= 700 && MediaQuery.of(context).size.width < 1000;
  static bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < 700;
}
