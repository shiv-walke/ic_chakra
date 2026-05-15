import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// Reusable Radio Button Group (controlled component)
/// - Stateless: selection controlled by parent via `selectedValue`
/// - Responsive: vertical (Column) or horizontal (Wrap) layout
/// - Accessible: semantics and large touch targets
class CustomRadioButtonGroup extends StatelessWidget {
  final List<String> options;
  final String? selectedValue;
  final ValueChanged<String> onChanged;
  final bool isDisabled;
  final bool isHorizontal;
  final String? labelText;
  final String? errorText;

  const CustomRadioButtonGroup({
    super.key,
    required this.options,
    required this.selectedValue,
    required this.onChanged,
    this.isDisabled = false,
    this.isHorizontal = false,
    this.labelText,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.radioColorsFromContext(context);

    final group = isHorizontal
        ? Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              for (final option in options)
                _buildOption(context, colors, option),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final option in options) ...[
                _buildOption(context, colors, option),
                const SizedBox(height: 8),
              ],
            ],
          );

    return Semantics(
      container: true,
      label: labelText != null && labelText!.isNotEmpty
          ? 'Radio group: $labelText'
          : 'Radio group',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (labelText != null) ...[
            Text(
              labelText!,
              style: AppTextStyles.radioGroupLabel.copyWith(
                color: isDisabled
                    ? colors.disabledLabelColor
                    : colors.labelColor,
              ),
            ),
            const SizedBox(height: 8),
          ],
          group,
          if (errorText != null && errorText!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              errorText!,
              style: AppTextStyles.radioError.copyWith(
                color: colors.errorColor,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildOption(
    BuildContext context,
    RadioButtonColorScheme colors,
    String option,
  ) {
    final selected = option == selectedValue;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      selected: selected,
      enabled: !isDisabled,
      label: option,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isDisabled ? null : () => onChanged(option),
          borderRadius: BorderRadius.circular(8),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Radio<String>(
                  value: option,
                  groupValue: selectedValue,
                  onChanged: isDisabled ? null : (v) => onChanged(v!),
                  materialTapTargetSize: MaterialTapTargetSize.padded,
                  fillColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.disabled)) {
                      return colors.disabledColor;
                    }
                    if (states.contains(WidgetState.selected)) {
                      return colors.activeColor;
                    }
                    return colors.inactiveColor;
                  }),
                ),
                Flexible(
                  child: Text(
                    option,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.radioLabel.copyWith(
                      color: isDisabled
                          ? colors.disabledLabelColor
                          : colors.labelColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
