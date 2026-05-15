import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';
import '../config/dimensions.dart';

/// A reusable TextField component with character filtering, responsive layout,
/// and built-in validation messaging.
///
/// Rules:
/// - No Color/TextStyle parameters; uses AppColors/AppTextStyles exclusively
/// - StatelessWidget, FlutterFlow compatible
/// - Responsive: mobile/tablet/desktop using LayoutBuilder
/// - Supports disabling copy/paste via contextMenuBuilder and selection toggle
class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final int? maxLength;
  final String allowedSpecialCharacters;
  final bool allowCopyPaste;
  final bool isDisabled;
  final ValueChanged<String>? onChanged;

  // Internal error message (configurable here)
  static const String _invalidCharError =
      'Only letters, numbers, and allowed special characters are permitted.';

  const CustomTextField({
    super.key,
    required this.controller,
    required this.allowedSpecialCharacters,
    this.labelText,
    this.hintText,
    this.maxLength,
    this.allowCopyPaste = true,
    this.isDisabled = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.textFieldColorsFromContext(context);
    final media = MediaQuery.of(context);
    final isMobile = media.size.width < 600;

    return Semantics(
      enabled: !isDisabled,
      label: labelText ?? 'Text input',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final verticalPadding = isMobile ? 12.0 : 14.0;
          final horizontalPadding = isMobile ? 12.0 : 14.0;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (labelText != null) ...[
                Text(
                  labelText!,
                  style: AppTextStyles.textFieldLabel.copyWith(
                    color: isDisabled
                        ? colors.disabledTextColor
                        : colors.labelColor,
                  ),
                ),
                SizedBox(height: isMobile ? 6 : 8),
              ],
              _FilteredTextField(
                controller: controller,
                hintText: hintText,
                maxLength: maxLength,
                allowedSpecialCharacters: allowedSpecialCharacters,
                allowCopyPaste: allowCopyPaste,
                isDisabled: isDisabled,
                colors: colors,
                horizontalPadding: horizontalPadding,
                verticalPadding: verticalPadding,
                onChanged: onChanged,
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Internal widget to handle filtering and error presentation.
class _FilteredTextField extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final int? maxLength;
  final String allowedSpecialCharacters;
  final bool allowCopyPaste;
  final bool isDisabled;
  final TextFieldColorScheme colors;
  final double horizontalPadding;
  final double verticalPadding;
  final ValueChanged<String>? onChanged;

  const _FilteredTextField({
    required this.controller,
    required this.hintText,
    required this.maxLength,
    required this.allowedSpecialCharacters,
    required this.allowCopyPaste,
    required this.isDisabled,
    required this.colors,
    required this.horizontalPadding,
    required this.verticalPadding,
    required this.onChanged,
  });

  @override
  State<_FilteredTextField> createState() => _FilteredTextFieldState();
}

class _FilteredTextFieldState extends State<_FilteredTextField> {
  String? _errorText;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(),
        if (_errorText != null) ...[
          const SizedBox(height: 8),
          Text(
            _errorText!,
            style: AppTextStyles.textFieldError.copyWith(
              color: widget.colors.errorTextColor,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }

  Widget _buildTextField() {
    final hasError = _errorText != null;
    final isValid = !hasError && widget.controller.text.isNotEmpty;
    final Color currentBorderColor = hasError
        ? widget.colors.errorTextColor
        : isValid
        ? widget.colors.successBorderColor
        : widget.colors.borderColor;
    final Color currentFocusedBorderColor = hasError
        ? widget.colors.errorTextColor
        : isValid
        ? widget.colors.successBorderColor
        : widget.colors.focusedBorderColor;

    Widget field = ConstrainedBox(
      constraints: const BoxConstraints(
        maxHeight: AppDimensions.textFieldHeight,
      ),
      child: TextField(
        controller: widget.controller,
        readOnly: widget.isDisabled,
        enabled: !widget.isDisabled,
        maxLength: widget.maxLength,
        enableInteractiveSelection: widget.allowCopyPaste,
        contextMenuBuilder: widget.allowCopyPaste
            ? null
            : (context, editableTextState) => const SizedBox.shrink(),
        cursorColor: widget.colors.cursorColor,
        style: AppTextStyles.textFieldInput.copyWith(
          color: widget.isDisabled
              ? widget.colors.disabledTextColor
              : widget.colors.textColor,
        ),
        decoration: InputDecoration(
          counterText: '',
          isDense: false,
          contentPadding: EdgeInsets.symmetric(
            vertical: widget.verticalPadding,
            horizontal: widget.horizontalPadding,
          ),
          hintText: widget.hintText,
          hintStyle: AppTextStyles.textFieldHint.copyWith(
            color: widget.colors.hintTextColor,
          ),
          filled: true,
          fillColor: widget.isDisabled
              ? widget.colors.disabledBackgroundColor
              : widget.colors.backgroundColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: currentBorderColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: currentBorderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: currentFocusedBorderColor),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: widget.colors.disabledBorderColor),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: widget.colors.errorTextColor),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: widget.colors.errorTextColor),
          ),
        ),
        onChanged: (value) {
          final filtered = _filterInput(value, widget.allowedSpecialCharacters);
          final hadInvalid = filtered != value;

          if (hadInvalid) {
            _setError(CustomTextField._invalidCharError);
          } else {
            _clearError();
          }

          final truncated =
              widget.maxLength != null && filtered.length > widget.maxLength!
              ? filtered.substring(0, widget.maxLength!)
              : filtered;

          // Preserve cursor position
          final selectionIndex = truncated.length;
          if (truncated != widget.controller.text) {
            widget.controller.value = TextEditingValue(
              text: truncated,
              selection: TextSelection.collapsed(offset: selectionIndex),
            );
          }

          widget.onChanged?.call(truncated);
        },
      ),
    );

    if (!widget.allowCopyPaste) {
      field = Shortcuts(
        shortcuts: <LogicalKeySet, Intent>{
          LogicalKeySet(LogicalKeyboardKey.control, LogicalKeyboardKey.keyV):
              DoNothingIntent(),
          LogicalKeySet(LogicalKeyboardKey.meta, LogicalKeyboardKey.keyV):
              DoNothingIntent(),
          LogicalKeySet(LogicalKeyboardKey.control, LogicalKeyboardKey.insert):
              DoNothingIntent(),
          LogicalKeySet(LogicalKeyboardKey.shift, LogicalKeyboardKey.insert):
              DoNothingIntent(),
        },
        child: Actions(
          actions: <Type, Action<Intent>>{PasteTextIntent: _BlockPasteAction()},
          child: field,
        ),
      );
    }

    return field;
  }

  String _filterInput(String input, String allowedSpecials) {
    final buffer = StringBuffer();
    final specialsSet = allowedSpecials.split('').toSet();

    for (final rune in input.runes) {
      final ch = String.fromCharCode(rune);
      final isLetter = RegExp(r'[A-Za-z]').hasMatch(ch);
      final isDigit = RegExp(r'[0-9]').hasMatch(ch);
      final isAllowedSpecial = specialsSet.contains(ch);

      if (isLetter || isDigit || isAllowedSpecial) {
        buffer.write(ch);
      }
    }

    return buffer.toString();
  }

  void _setError(String message) {
    if (_errorText == message) return;
    setState(() => _errorText = message);
  }

  void _clearError() {
    if (_errorText == null) return;
    setState(() => _errorText = null);
  }
}

class _BlockPasteAction extends Action<PasteTextIntent> {
  @override
  Object? invoke(PasteTextIntent intent) => null;
}
