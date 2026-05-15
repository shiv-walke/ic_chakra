import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// A reusable ElevatedButton component for the application
///
/// Provides a flexible button with support for:
/// - Loading state with circular progress indicator
/// - Disabled state with visual and functional handling
/// - Full-width option
/// - Leading and trailing icons
/// - Light/dark mode support
/// - Accessibility features
/// - Responsive design
/// - All colors from AppColors, all text styles from AppTextStyles
///
/// Controlled component - parent manages callbacks.
class CustomElevatedButton extends StatelessWidget {
  /// Button label text
  final String label;

  /// Callback when button is pressed
  /// Null when button is disabled or loading
  final VoidCallback? onPressed;

  /// Whether button is in loading state
  final bool isLoading;

  /// Whether button is disabled
  final bool isDisabled;

  /// Whether button should take full width
  final bool isFullWidth;

  /// Optional leading icon widget
  final Widget? leadingIcon;

  /// Optional trailing icon widget
  final Widget? trailingIcon;

  const CustomElevatedButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.isFullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.buttonColorsFromContext(context);
    final isMobile = MediaQuery.of(context).size.width < 600;

    // Determine if button should be enabled
    final isEnabled = !isDisabled && !isLoading && onPressed != null;

    return Semantics(
      enabled: isEnabled,
      button: true,
      onTap: isEnabled ? onPressed : null,
      label: label,
      child: Container(
        width: isFullWidth ? double.infinity : null,
        constraints: BoxConstraints(minHeight: isMobile ? 44 : 48),
        child: ElevatedButton(
          onPressed: isEnabled ? onPressed : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: _getBackgroundColor(colors, isEnabled),
            foregroundColor: _getForegroundColor(colors, isEnabled),
            disabledBackgroundColor: colors.disabledButtonColor,
            disabledForegroundColor: colors.disabledTextColor,
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 24,
              vertical: isMobile ? 10 : 12,
            ),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: _buildButtonContent(context, colors, isEnabled, isMobile),
        ),
      ),
    );
  }

  /// Get background color based on state
  Color _getBackgroundColor(ButtonColorScheme colors, bool isEnabled) {
    if (!isEnabled) {
      return colors.disabledButtonColor;
    }
    return colors.primaryButtonColor;
  }

  /// Get foreground (text) color based on state
  Color _getForegroundColor(ButtonColorScheme colors, bool isEnabled) {
    if (!isEnabled) {
      return colors.disabledTextColor;
    }
    return colors.primaryTextColor;
  }

  /// Build button content with icons and label
  Widget _buildButtonContent(
    BuildContext context,
    ButtonColorScheme colors,
    bool isEnabled,
    bool isMobile,
  ) {
    final isEnabled_ = !isDisabled && !isLoading && onPressed != null;

    if (isLoading) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: isMobile ? 16 : 18,
            height: isMobile ? 16 : 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                colors.loadingIndicatorColor,
              ),
            ),
          ),
          SizedBox(width: isMobile ? 8 : 10),
          Text(
            label,
            style: AppTextStyles.buttonText.copyWith(
              color: _getForegroundColor(colors, isEnabled_),
            ),
            textScaleFactor: MediaQuery.of(context).textScaleFactor,
          ),
        ],
      );
    }

    final hasLeadingIcon = leadingIcon != null;
    final hasTrailingIcon = trailingIcon != null;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasLeadingIcon) ...[
          leadingIcon!,
          SizedBox(width: isMobile ? 8 : 10),
        ],
        Text(
          label,
          style: AppTextStyles.buttonText.copyWith(
            color: _getForegroundColor(colors, isEnabled_),
          ),
          textScaleFactor: MediaQuery.of(context).textScaleFactor,
        ),
        if (hasTrailingIcon) ...[
          SizedBox(width: isMobile ? 8 : 10),
          trailingIcon!,
        ],
      ],
    );
  }
}
