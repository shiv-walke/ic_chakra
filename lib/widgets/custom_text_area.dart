import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// A reusable text area component for ICICI Chakra.
///
/// Features:
/// - Multi-line text input
/// - Character counter (optional)
/// - Scrollable input
/// - Validation support
/// - Disabled state
class CustomTextArea extends StatefulWidget {
  /// Text controller for the field
  final TextEditingController controller;

  /// Label displayed above the field
  final String? labelText;

  /// Placeholder text
  final String? hintText;

  /// Maximum character limit
  final int? maxLength;

  /// Minimum number of lines to show
  final int minLines;

  /// Maximum number of lines before scrolling
  final int maxLines;

  /// Whether field is disabled
  final bool isDisabled;

  /// Callback when text changes
  final ValueChanged<String>? onChanged;

  /// Error text displayed below field
  final String? errorText;

  /// Whether to show character counter
  final bool showCharacterCounter;

  const CustomTextArea({
    super.key,
    required this.controller,
    this.labelText,
    this.hintText,
    this.maxLength,
    this.minLines = 4,
    this.maxLines = 8,
    this.isDisabled = false,
    this.onChanged,
    this.errorText,
    this.showCharacterCounter = true,
  });

  @override
  State<CustomTextArea> createState() => _CustomTextAreaState();
}

class _CustomTextAreaState extends State<CustomTextArea> {
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_handleFocusChange);
    // Rebuild on text changes to update counter
    widget.controller.addListener(_handleTextChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    widget.controller.removeListener(_handleTextChange);
    super.dispose();
  }

  void _handleFocusChange() {
    if (mounted) {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    }
  }

  void _handleTextChange() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.formColorsFromContext(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF1F2937);

    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;

    final currentBorderColor = hasError
        ? colors.errorColor
        : _isFocused
        ? colors.focusColor
        : colors.borderColor;

    final currentBackgroundColor = widget.isDisabled
        ? colors.disabledBackgroundColor
        : Colors.white;

    final currentTextColor = widget.isDisabled
        ? colors.disabledColor
        : textColor;

    final currentHintColor = colors.helperColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.labelText != null) ...[
          Text(
            widget.labelText!,
            style: AppTextStyles.formLabel.copyWith(color: textColor),
          ),
          const SizedBox(height: 8),
        ],
        TextField(
          controller: widget.controller,
          focusNode: _focusNode,
          enabled: !widget.isDisabled,
          minLines: widget.minLines,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          onChanged: widget.onChanged,
          style: AppTextStyles.textFieldInput.copyWith(color: currentTextColor),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: AppTextStyles.textFieldHint.copyWith(
              color: currentHintColor,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: currentBorderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: hasError ? colors.errorColor : colors.borderColor,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: hasError ? colors.errorColor : colors.focusColor,
                width: 2,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: colors.disabledBackgroundColor,
                width: 1,
              ),
            ),
            filled: true,
            fillColor: currentBackgroundColor,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            counterText: widget.showCharacterCounter && widget.maxLength != null
                ? '${widget.controller.text.length}/${widget.maxLength}'
                : '',
            counterStyle: AppTextStyles.caption.copyWith(
              color: colors.helperColor,
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 4),
          Text(
            widget.errorText!,
            style: AppTextStyles.formError.copyWith(color: colors.errorColor),
          ),
        ],
      ],
    );
  }
}
