import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// A reusable text button component for ICICI Chakra.
///
/// Features:
/// - Text-only button (no background)
/// - Loading state with spinner
/// - Disabled state
/// - Responsive design
class CustomTextButton extends StatelessWidget {
  /// Button label text
  final String label;

  /// Callback when button is pressed
  final VoidCallback? onPressed;

  /// Whether button is disabled
  final bool isDisabled;

  /// Whether button is in loading state
  final bool isLoading;

  const CustomTextButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isDisabled = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.formColorsFromContext(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF1F2937);

    final isActive = !isDisabled && !isLoading;
    final buttonTextColor = isActive
        ? colors.focusColor
        : isDisabled
        ? colors.disabledColor
        : colors.focusColor.withOpacity(0.7);

    return TextButton(
      onPressed: isActive ? onPressed : null,
      style: TextButton.styleFrom(
        foregroundColor: buttonTextColor,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        minimumSize: const Size(48, 48),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: isLoading
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(colors.focusColor),
              ),
            )
          : Text(
              label,
              style: AppTextStyles.buttonSmall.copyWith(color: buttonTextColor),
            ),
    );
  }
}
