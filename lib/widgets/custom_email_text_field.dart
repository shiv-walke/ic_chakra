import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';
import '../config/dimensions.dart';

/// A reusable email-only TextField component with built-in validation
///
/// Rules:
/// - No Color/TextStyle parameters; uses AppColors/AppTextStyles exclusively
/// - Validates email format (local-part@domain)
/// - Allows alphanumerics and special chars: . _ % + - in local-part
/// - Rejects spaces and invalid email formats
/// - Responsive: mobile/tablet/desktop using LayoutBuilder/MediaQuery
/// - Copy/paste can be disabled
/// - FlutterFlow compatible
class CustomEmailTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final int? maxLength;
  final bool allowCopyPaste;
  final bool isDisabled;
  final ValueChanged<String>? onChanged;

  const CustomEmailTextField({
    super.key,
    required this.controller,
    this.labelText,
    this.hintText,
    this.maxLength = 254, // RFC 5321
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
      label: labelText ?? 'Email input',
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
              _EmailTextFieldInput(
                controller: controller,
                hintText: hintText,
                maxLength: maxLength,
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

/// Internal widget to handle email validation
class _EmailTextFieldInput extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final int? maxLength;
  final bool allowCopyPaste;
  final bool isDisabled;
  final TextFieldColorScheme colors;
  final double horizontalPadding;
  final double verticalPadding;
  final ValueChanged<String>? onChanged;

  const _EmailTextFieldInput({
    required this.controller,
    required this.hintText,
    required this.maxLength,
    required this.allowCopyPaste,
    required this.isDisabled,
    required this.colors,
    required this.horizontalPadding,
    required this.verticalPadding,
    required this.onChanged,
  });

  @override
  State<_EmailTextFieldInput> createState() => _EmailTextFieldInputState();
}

class _EmailTextFieldInputState extends State<_EmailTextFieldInput> {
  String? _errorText;

  // RFC 5321/5322 compliant email regex
  // Allows: alphanumerics, . _ % + - in local-part, followed by @ and domain
  // Regex reserved for future use if needed.

  // Stricter validation for complete email
  static final RegExp _completeEmailRegex = RegExp(
    r'^[a-zA-Z0-9._+%-]+@[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(\.[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$',
  );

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
        keyboardType: TextInputType.emailAddress,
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
          final filtered = _filterEmail(value);
          final validation = _validateEmail(filtered);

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

  String _filterEmail(String input) {
    final buffer = StringBuffer();

    for (final rune in input.runes) {
      final char = String.fromCharCode(rune);

      // Allow alphanumerics
      if (RegExp(r'[a-zA-Z0-9]').hasMatch(char)) {
        buffer.write(char);
        continue;
      }

      // Allow special characters valid in email
      if (RegExp(r'[@._+%-]').hasMatch(char)) {
        buffer.write(char);
        continue;
      }

      // Reject everything else (spaces, invalid chars, etc.)
    }

    return buffer.toString();
  }

  Map<String, dynamic> _validateEmail(String value) {
    if (value.isEmpty) {
      return {'isValid': false, 'error': 'Email is required'};
    }

    // Check for spaces
    if (value.contains(' ')) {
      return {'isValid': false, 'error': 'Email cannot contain spaces'};
    }

    // Email must contain @ symbol
    if (!value.contains('@')) {
      return {'isValid': false, 'error': 'Email must contain @ symbol'};
    }

    // Check for multiple @
    if (value.split('@').length > 2) {
      return {'isValid': false, 'error': 'Email can contain only one @ symbol'};
    }

    // Split into local and domain parts
    final parts = value.split('@');
    final localPart = parts[0];
    final domainPart = parts.length > 1 ? parts[1] : '';

    // Validate local part
    if (localPart.isEmpty) {
      return {'isValid': false, 'error': 'Local part cannot be empty'};
    }

    if (localPart.startsWith('.') || localPart.endsWith('.')) {
      return {
        'isValid': false,
        'error': 'Local part cannot start or end with a dot',
      };
    }

    if (localPart.contains('..')) {
      return {
        'isValid': false,
        'error': 'Local part cannot have consecutive dots',
      };
    }

    // Domain part validation
    if (domainPart.isEmpty) {
      return {'isValid': false, 'error': 'Domain is required after @'};
    }

    // Validate domain part
    if (!domainPart.contains('.')) {
      return {
        'isValid': false,
        'error': 'Domain must contain a dot (e.g., example.com)',
      };
    }

    if (domainPart.startsWith('.') || domainPart.endsWith('.')) {
      return {
        'isValid': false,
        'error': 'Domain cannot start or end with a dot',
      };
    }

    if (domainPart.contains('..')) {
      return {'isValid': false, 'error': 'Domain cannot have consecutive dots'};
    }

    // Check if domain has valid TLD (at least 2 characters after last dot)
    final domainParts = domainPart.split('.');
    final tld = domainParts.last;
    if (tld.length < 2) {
      return {
        'isValid': false,
        'error': 'Domain must have valid extension (e.g., .com, .org)',
      };
    }

    // Full email validation
    if (_completeEmailRegex.hasMatch(value)) {
      return {'isValid': true, 'error': null};
    }

    return {'isValid': false, 'error': 'Invalid email format'};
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
