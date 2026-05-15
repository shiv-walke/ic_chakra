import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';
import '../config/dimensions.dart';

/// A reusable numeric-only TextField component with decimal and negative support
///
/// Rules:
/// - No Color/TextStyle parameters; uses AppColors/AppTextStyles exclusively
/// - Responsive: mobile/tablet/desktop using LayoutBuilder/MediaQuery
/// - Supports decimal points with configurable precision
/// - Supports negative numbers with sign only at the beginning
/// - Copy/paste can be disabled
/// - FlutterFlow compatible
class CustomNumericTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final int? maxLength;
  final bool allowDecimal;
  final int? decimalPlaces;
  final bool allowNegative;
  final bool allowCopyPaste;
  final bool isDisabled;
  final ValueChanged<String>? onChanged;

  const CustomNumericTextField({
    super.key,
    required this.controller,
    this.labelText,
    this.hintText,
    this.maxLength,
    this.allowDecimal = false,
    this.decimalPlaces,
    this.allowNegative = false,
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
      label: labelText ?? 'Numeric input',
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
              _NumericTextFieldInput(
                controller: controller,
                hintText: hintText,
                maxLength: maxLength,
                allowDecimal: allowDecimal,
                decimalPlaces: decimalPlaces,
                allowNegative: allowNegative,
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

/// Internal widget to handle numeric filtering and validation
class _NumericTextFieldInput extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final int? maxLength;
  final bool allowDecimal;
  final int? decimalPlaces;
  final bool allowNegative;
  final bool allowCopyPaste;
  final bool isDisabled;
  final TextFieldColorScheme colors;
  final double horizontalPadding;
  final double verticalPadding;
  final ValueChanged<String>? onChanged;

  const _NumericTextFieldInput({
    required this.controller,
    required this.hintText,
    required this.maxLength,
    required this.allowDecimal,
    required this.decimalPlaces,
    required this.allowNegative,
    required this.allowCopyPaste,
    required this.isDisabled,
    required this.colors,
    required this.horizontalPadding,
    required this.verticalPadding,
    required this.onChanged,
  });

  @override
  State<_NumericTextFieldInput> createState() => _NumericTextFieldInputState();
}

class _NumericTextFieldInputState extends State<_NumericTextFieldInput> {
  String? _errorText;

  @override
  Widget build(BuildContext context) {
    // Determine keyboard type based on decimal support
    final keyboardType = widget.allowDecimal
        ? const TextInputType.numberWithOptions(decimal: true, signed: false)
        : TextInputType.number;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(keyboardType),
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

  Widget _buildTextField(TextInputType keyboardType) {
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
        keyboardType: keyboardType,
        maxLength: widget.maxLength,
        enableInteractiveSelection: widget.allowCopyPaste,
        contextMenuBuilder: widget.allowCopyPaste
            ? null
            : (context, editableTextState) => const SizedBox.shrink(),
        inputFormatters: [
          FilteringTextInputFormatter.allow(
            RegExp(widget.allowNegative ? r'[\d\.\-]' : r'[\d\.]'),
          ),
        ],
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
          final filtered = _filterNumeric(value);
          final validation = _validateNumeric(filtered);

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

  String _filterNumeric(String input) {
    final buffer = StringBuffer();
    bool hasDecimal = false;
    bool hasNegative = false;
    int decimalCount = 0;

    for (int i = 0; i < input.length; i++) {
      final char = input[i];

      // Handle negative sign (only at the beginning)
      if (char == '-' && widget.allowNegative && i == 0 && !hasNegative) {
        buffer.write('-');
        hasNegative = true;
        continue;
      }

      // Handle decimal point (only once if allowed)
      if (char == '.' && widget.allowDecimal && !hasDecimal) {
        buffer.write('.');
        hasDecimal = true;
        continue;
      }

      // Handle digits
      if (RegExp(r'[0-9]').hasMatch(char)) {
        // Check decimal places limit
        if (hasDecimal) {
          decimalCount++;
          if (widget.decimalPlaces != null &&
              decimalCount > widget.decimalPlaces!) {
            continue;
          }
        }
        buffer.write(char);
      }
    }

    return buffer.toString();
  }

  Map<String, dynamic> _validateNumeric(String value) {
    if (value.isEmpty) {
      return {'isValid': true, 'error': null};
    }

    // Check for multiple decimal points
    if (value.split('.').length > 2) {
      return {'isValid': false, 'error': 'Only one decimal point is allowed'};
    }

    // Check for invalid negative placement
    if (value.contains('-') && !value.startsWith('-')) {
      return {
        'isValid': false,
        'error': 'Negative sign must be at the beginning',
      };
    }

    // Check decimal places if set
    if (widget.allowDecimal && widget.decimalPlaces != null) {
      final parts = value.split('.');
      if (parts.length == 2 && parts[1].length > widget.decimalPlaces!) {
        return {
          'isValid': false,
          'error': 'Maximum ${widget.decimalPlaces} decimal places allowed',
        };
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
