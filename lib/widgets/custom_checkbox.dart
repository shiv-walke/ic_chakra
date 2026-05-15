import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// A reusable, fully customizable Checkbox component
///
/// Provides a flexible checkbox with support for:
/// - Controlled state (parent manages state)
/// - Label text with automatic spacing
/// - Disabled state
/// - Full row tappable
/// - Light/dark mode support
/// - Responsive sizing
/// - Accessible design
///
/// Does not handle navigation - parent manages state via callback.
class CustomCheckbox extends StatelessWidget {
  /// Checkbox label (optional)
  final String? label;

  /// Whether checkbox is checked
  final bool isChecked;

  /// Callback when checkbox state changes
  final ValueChanged<bool> onChanged;

  /// Whether checkbox is disabled
  final bool isDisabled;

  /// Custom semantic label (if different from label)
  final String? semanticLabel;

  const CustomCheckbox({
    super.key,
    this.label,
    required this.isChecked,
    required this.onChanged,
    this.isDisabled = false,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.formColorsFromContext(context);
    final isMobile = MediaQuery.of(context).size.width < 600;

    // Determine colors based on state
    final checkboxColor = isDisabled
        ? colors.checkboxDisabledColor
        : isChecked
        ? colors.checkboxCheckedColor
        : colors.checkboxUncheckedColor;

    final labelColor = isDisabled ? colors.disabledColor : colors.labelColor;

    return GestureDetector(
      onTap: isDisabled ? null : () => onChanged(!isChecked),
      child: Semantics(
        enabled: !isDisabled,
        checked: isChecked,
        onTap: isDisabled ? null : () => onChanged(!isChecked),
        label: semanticLabel ?? label ?? 'Checkbox',
        child: Opacity(
          opacity: isDisabled ? 0.6 : 1.0,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Custom checkbox widget
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: isChecked
                        ? colors.checkboxCheckedColor
                        : colors.checkboxBorderColor,
                    width: 2,
                  ),
                  color: isChecked ? checkboxColor : Colors.transparent,
                ),
                child: isChecked
                    ? Center(
                        child: Icon(
                          Icons.check,
                          size: 14,
                          color: colors.backgroundColor,
                        ),
                      )
                    : null,
              ),

              // Label if provided
              if (label != null) ...[
                SizedBox(width: isMobile ? 8 : 12),
                Flexible(
                  child: Text(
                    label!,
                    style: AppTextStyles.checkboxLabel.copyWith(
                      color: labelColor,
                    ),
                    textScaleFactor: MediaQuery.of(context).textScaleFactor,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
