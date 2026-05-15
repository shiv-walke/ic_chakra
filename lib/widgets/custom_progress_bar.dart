import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// A reusable progress bar component for ICICI Chakra.
///
/// Features:
/// - Linear progress bar
/// - Determinate and indeterminate modes
/// - Optional percentage display
/// - Optional label
/// - Smooth animations
class CustomProgressBar extends StatelessWidget {
  /// Progress value from 0.0 to 1.0
  /// null for indeterminate
  final double? value;

  /// Label displayed above the progress bar
  final String? labelText;

  /// Whether to show percentage text
  final bool showPercentage;

  const CustomProgressBar({
    super.key,
    this.value,
    this.labelText,
    this.showPercentage = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.formColorsFromContext(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF1F2937);

    // Clamp value between 0 and 1
    final clampedValue = value != null
        ? (value! < 0 ? 0.0 : (value! > 1 ? 1.0 : value!))
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (labelText != null) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                labelText!,
                style: AppTextStyles.formLabel.copyWith(color: textColor),
              ),
              if (showPercentage && clampedValue != null)
                Text(
                  '${(clampedValue * 100).toStringAsFixed(0)}%',
                  style: AppTextStyles.formHelper.copyWith(
                    color: colors.focusColor,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: clampedValue,
            minHeight: 6,
            backgroundColor: colors.borderColor,
            valueColor: AlwaysStoppedAnimation<Color>(colors.focusColor),
          ),
        ),
        if (showPercentage && clampedValue != null && labelText == null) ...[
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '${(clampedValue * 100).toStringAsFixed(0)}%',
              style: AppTextStyles.caption.copyWith(color: colors.focusColor),
            ),
          ),
        ],
      ],
    );
  }
}
