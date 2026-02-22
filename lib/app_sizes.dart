/// Centralized sizing constants for VangtiChai app.
/// No hardcoded values in the layout — everything references this file.
class AppSizes {
  AppSizes._();

  // --- Breakpoints ---
  static const double tabletBreakpoint = 600.0;

  // --- Amount Display ---
  static const double amountFontSizePhone = 32.0;
  static const double amountFontSizeTablet = 48.0;
  static const double amountPaddingPhone = 16.0;
  static const double amountPaddingTablet = 24.0;

  // --- Keypad ---
  static const double keypadButtonFontSizePhone = 24.0;
  static const double keypadButtonFontSizeTablet = 32.0;
  static const double keypadSpacingPhone = 8.0;
  static const double keypadSpacingTablet = 12.0;
  static const double keypadPaddingPhone = 8.0;
  static const double keypadPaddingTablet = 16.0;
  static const double keypadButtonMinHeightPhone = 56.0;
  static const double keypadButtonMinHeightTablet = 72.0;

  // --- Change Table ---
  static const double tableFontSizePhone = 16.0;
  static const double tableFontSizeTablet = 22.0;
  static const double tableHeaderFontSizePhone = 18.0;
  static const double tableHeaderFontSizeTablet = 24.0;
  static const double tablePaddingPhone = 8.0;
  static const double tablePaddingTablet = 16.0;
  static const double tableCellPaddingPhone = 6.0;
  static const double tableCellPaddingTablet = 10.0;

  // --- General ---
  static const double borderRadiusPhone = 12.0;
  static const double borderRadiusTablet = 16.0;

  /// Returns true if the given width qualifies as a tablet.
  static bool isTablet(double width) => width >= tabletBreakpoint;
}
