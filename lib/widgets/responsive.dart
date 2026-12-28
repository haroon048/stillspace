/// Simple responsive breakpoints for web layouts.
class Responsive {
  Responsive._();

  static bool isDesktop(double width) => width >= 1100;
  static bool isTablet(double width) => width >= 800 && width < 1100;
  static bool isMobile(double width) => width < 800;
  static bool isSmallMobile(double width) => width < 560;

  /// Number of grid columns for card layouts.
  static int columns(double width) {
    if (width >= 1100) return 3;
    if (width >= 700) return 2;
    return 1;
  }

  /// Horizontal page padding.
  static double pagePadding(double width) {
    if (width >= 1100) return 48;
    if (width >= 800) return 32;
    return 20;
  }
}
