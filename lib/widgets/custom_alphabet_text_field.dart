import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';
import '../config/dimensions.dart';

/// A reusable alphabet-only TextField component
///
/// Rules:
/// - No Color/TextStyle parameters; uses AppColors/AppTextStyles exclusively
/// - Allows only alphabets (A-Z, a-z)
/// - Optionally allows spaces and specific special characters
/// - Rejects numbers and other characters
/// - Responsive: mobile/tablet/desktop using LayoutBuilder/MediaQuery
/// - Copy/paste can be disabled
/// - FlutterFlow compatible
class CustomAlphabetTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final int? maxLength;
  final bool allowSpaces;
  final String allowedSpecialCharacters;
  final bool allowCopyPaste;
  final bool isDisabled;
  final ValueChanged<String>? onChanged;

  const CustomAlphabetTextField({
    super.key,
    required this.controller,
    this.labelText,
    this.hintText,
    this.maxLength,
    this.allowSpaces = true,
    this.allowedSpecialCharacters = '',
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
      label: labelText ?? 'Alphabet input',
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
              _AlphabetTextFieldInput(
                controller: controller,
                hintText: hintText,
                maxLength: maxLength,
                allowSpaces: allowSpaces,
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

/// Internal widget to handle alphabet filtering and validation
class _AlphabetTextFieldInput extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final int? maxLength;
  final bool allowSpaces;
  final String allowedSpecialCharacters;
  final bool allowCopyPaste;
  final bool isDisabled;
  final TextFieldColorScheme colors;
  final double horizontalPadding;
  final double verticalPadding;
  final ValueChanged<String>? onChanged;

  const _AlphabetTextFieldInput({
    required this.controller,
    required this.hintText,
    required this.maxLength,
    required this.allowSpaces,
    required this.allowedSpecialCharacters,
    required this.allowCopyPaste,
    required this.isDisabled,
    required this.colors,
    required this.horizontalPadding,
    required this.verticalPadding,
    required this.onChanged,
  });

  @override
  State<_AlphabetTextFieldInput> createState() =>
      _AlphabetTextFieldInputState();
}

class _AlphabetTextFieldInputState extends State<_AlphabetTextFieldInput> {
  String? _errorText;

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
          final filtered = _filterAlphabet(value);
          final validation = _validateAlphabet(filtered);

          if (!validation['isValid']) {
            _setError(validation['error'] as String);
          } else {
            _clearError();
          }

          // Update controller with filtered value
          if (filtered != widget.controller.text) {
            final selectionIndex = filtered.length;
            widget.controller.value = TextEditingValue(
              text: filtered,
              selection: TextSelection.collapsed(offset: selectionIndex),
            );
          }

          widget.onChanged?.call(filtered);
        },
      ),
    );

    // Block paste shortcuts if not allowed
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

  String _filterAlphabet(String input) {
    final buffer = StringBuffer();
    final specialsSet = widget.allowedSpecialCharacters.split('').toSet();

    for (final rune in input.runes) {
      final char = String.fromCharCode(rune);

      // Allow alphabets (A-Z, a-z)
      final isLetter = RegExp(r'[A-Za-z]').hasMatch(char);
      if (isLetter) {
        buffer.write(char);
        continue;
      }

      // Allow spaces if enabled
      if (char == ' ' && widget.allowSpaces) {
        buffer.write(char);
        continue;
      }

      // Allow specified special characters
      if (specialsSet.contains(char)) {
        buffer.write(char);
        continue;
      }

      // Reject everything else (numbers, invalid special chars, etc.)
    }

    return buffer.toString();
  }

  Map<String, dynamic> _validateAlphabet(String value) {
    if (value.isEmpty) {
      return {'isValid': true, 'error': null};
    }

    // Check for numbers
    if (RegExp(r'[0-9]').hasMatch(value)) {
      return {'isValid': false, 'error': 'Numbers are not allowed'};
    }

    // Check for invalid special characters
    final allowedSet = widget.allowedSpecialCharacters.split('').toSet();
    for (final char in value.split('')) {
      final isLetter = RegExp(r'[A-Za-z]').hasMatch(char);
      final isSpace = char == ' ' && widget.allowSpaces;
      final isAllowedSpecial = allowedSet.contains(char);

      if (!isLetter && !isSpace && !isAllowedSpecial && char.isNotEmpty) {
        return {'isValid': false, 'error': 'Invalid character detected'};
      }
    }

    return {'isValid': true, 'error': null};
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
