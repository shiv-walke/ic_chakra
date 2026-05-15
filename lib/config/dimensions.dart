/// Centralized dimensions configuration for consistent sizing across components.
///
/// All dimensional values should be defined here to ensure consistency and easy updates.
class AppDimensions {
  // Text Field Dimensions
  /// Standard height for all text input fields
  static const double textFieldHeight = 42.0;

  /// Minimum touch target height (accessibility guideline)
  static const double minTouchTarget = 48.0;

  /// Border radius for input fields
  static const double textFieldBorderRadius = 8.0;

  // Spacing
  /// Standard spacing between elements
  static const double standardSpacing = 16.0;

  /// Small spacing between elements
  static const double smallSpacing = 8.0;

  /// Large spacing between sections
  static const double largeSpacing = 24.0;

  // Icon Sizes
  /// Standard icon size
  static const double iconSize = 24.0;

  /// Small icon size
  static const double smallIconSize = 20.0;

  /// Large icon size
  static const double largeIconSize = 32.0;

  // Button Dimensions
  /// Standard button height
  static const double buttonHeight = 48.0;

  /// Small button height
  static const double smallButtonHeight = 36.0;

  /// Large button height
  static const double largeButtonHeight = 56.0;

  // Responsive Breakpoints
  /// Mobile breakpoint (below this is mobile)
  static const double mobileBreakpoint = 600.0;

  /// Tablet breakpoint (below this is tablet)
  static const double tabletBreakpoint = 900.0;

  /// Desktop breakpoint (above this is desktop)
  static const double desktopBreakpoint = 1200.0;

  /// Private constructor to prevent instantiation
  AppDimensions._();
}
