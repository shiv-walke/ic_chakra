import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// Reusable chip list with removable chips.
///
/// - Stateless: parent owns the chip list and handles removal.
/// - Responsive: wraps on narrow layouts; optional horizontal scroll.
/// - Accessibility: semantics on chip and remove control; keyboard friendly.
class CustomChipWithRemoveButton extends StatelessWidget {
  final List<String> chips;
  final ValueChanged<int> onChipRemoved;
  final bool isDisabled;
  final bool isScrollable;

  const CustomChipWithRemoveButton({
    super.key,
    required this.chips,
    required this.onChipRemoved,
    this.isDisabled = false,
    this.isScrollable = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.chipColorsFromContext(context);
    final chipWidgets = List<Widget>.generate(
      chips.length,
      (index) => _buildChip(context, colors, index, chips[index]),
    );

    if (isScrollable) {
      final children = <Widget>[];
      for (var i = 0; i < chipWidgets.length; i++) {
        children.add(chipWidgets[i]);
        if (i != chipWidgets.length - 1) {
          children.add(const SizedBox(width: 8));
        }
      }

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(children: children),
      );
    }

    return Wrap(spacing: 8, runSpacing: 8, children: chipWidgets);
  }

  Widget _buildChip(
    BuildContext context,
    ChipColorScheme colors,
    int index,
    String label,
  ) {
    // Cap only very long labels; otherwise size tightly to content
    final maxLabelWidth = MediaQuery.of(context).size.width * 0.6;
    final disabled = isDisabled;

    return Semantics(
      label: 'Chip $label',
      enabled: !disabled,
      child: Container(
        decoration: BoxDecoration(
          color: disabled
              ? colors.disabledBackgroundColor
              : colors.backgroundColor,
          border: Border.all(
            color: disabled ? colors.disabledBorderColor : colors.borderColor,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxLabelWidth),
                child: Text(
                  label,
                  style: AppTextStyles.chipLabel.copyWith(
                    color: disabled
                        ? colors.disabledTextColor
                        : colors.textColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  softWrap: false,
                ),
              ),
              _buildRemoveButton(colors, index, label, disabled),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRemoveButton(
    ChipColorScheme colors,
    int index,
    String label,
    bool disabled,
  ) {
    return Semantics(
      button: true,
      enabled: !disabled,
      label: 'Remove $label',
      child: IconButton(
        onPressed: disabled ? null : () => onChipRemoved(index),
        icon: Icon(
          Icons.close,
          size: 18,
          color: disabled
              ? colors.disabledRemoveIconColor
              : colors.removeIconColor,
        ),
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
        splashRadius: 24,
        tooltip: disabled ? null : 'Remove',
      ),
    );
  }
}
