import 'package:material_ui/material_ui.dart';

/// Simple breakpoints for responsive layout decisions.
class Responsive {
  static const double compactMax = 600;
  static const double mediumMax = 1024;

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < compactMax;

  static bool isMedium(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= compactMax && width < mediumMax;
  }

  static bool isExpanded(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= mediumMax;

  /// Returns a horizontal content padding that scales with screen width.
  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= mediumMax) return 32;
    if (width >= compactMax) return 24;
    return 16;
  }

  /// Constrains content width on large screens for readability.
  static double maxContentWidth(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= mediumMax) return 1100;
    if (width >= compactMax) return 840;
    return width;
  }
}

