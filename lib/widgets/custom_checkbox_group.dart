import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';
import 'custom_checkbox.dart';

/// A reusable CheckboxGroup component for managing multiple selections
///
/// Provides a flexible checkbox group with support for:
/// - Multiple option selection
/// - Vertical or horizontal layout
/// - Group label
/// - Error state and message
/// - Disabled state affecting entire group
/// - Responsive design
/// - Full accessibility
/// - Light/dark mode support
///
/// Controlled component - parent manages state via onChanged callback.
class CustomCheckboxGroup extends StatelessWidget {
  /// List of option labels to display
  final List<String> options;

  /// List of currently selected option values
  final List<String> selectedValues;

  /// Callback when selection changes
  /// Returns updated list of selected values
  final ValueChanged<List<String>> onChanged;

  /// Optional group label displayed above options
  final String? groupLabel;

  /// Whether entire group is disabled
  final bool isDisabled;

  /// Whether group is in error state
  final bool isError;

  /// Error message displayed below group (shown when isError is true)
  final String? errorText;

  /// Whether to display options horizontally (true) or vertically (false)
  final bool isHorizontal;

  const CustomCheckboxGroup({
    super.key,
    required this.options,
    required this.selectedValues,
    required this.onChanged,
    this.groupLabel,
    this.isDisabled = false,
    this.isError = false,
    this.errorText,
    this.isHorizontal = false,
  });

  void _handleCheckboxChange(String value, bool isChecked) {
    final updatedValues = List<String>.from(selectedValues);

    if (isChecked) {
      // Add to selection if not already present
      if (!updatedValues.contains(value)) {
        updatedValues.add(value);
      }
    } else {
      // Remove from selection
      updatedValues.remove(value);
    }

    onChanged(updatedValues);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.formColorsFromContext(context);
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Semantics(
      enabled: !isDisabled,
      label: groupLabel ?? 'Checkbox group',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Group label if provided
          if (groupLabel != null) ...[
            Semantics(
              enabled: true,
              label: groupLabel!,
              child: Text(
                groupLabel!,
                style: AppTextStyles.formLabel.copyWith(
                  color: isDisabled ? colors.disabledColor : colors.labelColor,
                ),
                textScaleFactor: MediaQuery.of(context).textScaleFactor,
              ),
            ),
            SizedBox(height: isMobile ? 10 : 12),
          ],

          // Checkboxes container
          Semantics(
            enabled: !isDisabled,
            child: Container(
              child: isHorizontal
                  ? _buildHorizontalLayout(context, colors, isMobile)
                  : _buildVerticalLayout(context, colors, isMobile),
            ),
          ),

          // Error message if present
          if (isError && errorText != null) ...[
            SizedBox(height: isMobile ? 6 : 8),
            Semantics(
              enabled: true,
              label: 'Error: $errorText',
              child: Text(
                errorText!,
                style: AppTextStyles.formError.copyWith(
                  color: colors.errorColor,
                ),
                textScaleFactor: MediaQuery.of(context).textScaleFactor,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Builds vertical layout for checkboxes
  Widget _buildVerticalLayout(
    BuildContext context,
    FormColorScheme colors,
    bool isMobile,
  ) {
    return Column(
      children: List.generate(options.length, (index) {
        final option = options[index];
        final isSelected = selectedValues.contains(option);

        return Padding(
          padding: EdgeInsets.only(
            bottom: index < options.length - 1 ? (isMobile ? 8.0 : 12.0) : 0,
          ),
          child: GestureDetector(
            onTap: isDisabled
                ? null
                : () => _handleCheckboxChange(option, !isSelected),
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: isMobile ? 8 : 10,
                horizontal: isMobile ? 0 : 0,
              ),
              color: isDisabled ? colors.disabledBackgroundColor : null,
              child: Semantics(
                enabled: !isDisabled,
                button: true,
                onTap: isDisabled
                    ? null
                    : () => _handleCheckboxChange(option, !isSelected),
                child: CustomCheckbox(
                  label: option,
                  isChecked: isSelected,
                  onChanged: (value) {
                    if (!isDisabled) {
                      _handleCheckboxChange(option, value);
                    }
                  },
                  isDisabled: isDisabled,
                  semanticLabel: option,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  /// Builds horizontal layout for checkboxes using Wrap
  Widget _buildHorizontalLayout(
    BuildContext context,
    FormColorScheme colors,
    bool isMobile,
  ) {
    return Wrap(
      spacing: isMobile ? 12.0 : 16.0,
      runSpacing: isMobile ? 8.0 : 10.0,
      children: List.generate(options.length, (index) {
        final option = options[index];
        final isSelected = selectedValues.contains(option);

        return GestureDetector(
          onTap: isDisabled
              ? null
              : () => _handleCheckboxChange(option, !isSelected),
          child: Semantics(
            enabled: !isDisabled,
            button: true,
            onTap: isDisabled
                ? null
                : () => _handleCheckboxChange(option, !isSelected),
            child: CustomCheckbox(
              label: option,
              isChecked: isSelected,
              onChanged: (value) {
                if (!isDisabled) {
                  _handleCheckboxChange(option, value);
                }
              },
              isDisabled: isDisabled,
              semanticLabel: option,
            ),
          ),
        );
      }),
    );
  }
}
