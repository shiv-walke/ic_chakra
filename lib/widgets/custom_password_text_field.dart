import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';
import '../config/dimensions.dart';

/// A reusable password TextField component with real-time validation.
///
/// Features:
/// - Show/hide password toggle
/// - Real-time validation with 5 mandatory rules
/// - Visual feedback (green/red) for each validation rule
/// - Optional copy/paste disable
/// - Responsive design for mobile, tablet, and web
/// - Integrated with AppColors and AppTextStyles
/// - FlutterFlow compatible
class CustomPasswordTextField extends StatefulWidget {
  /// TextEditingController for password input
  final TextEditingController controller;

  /// Label text above the input field
  final String? labelText;

  /// Hint text inside the input field
  final String? hintText;

  /// Whether to allow copy/paste operations
  final bool allowCopyPaste;

  /// Whether the field is disabled
  final bool isDisabled;

  /// Callback when text changes
  final ValueChanged<String>? onChanged;

  /// Callback when password validation state changes
  final ValueChanged<bool>? onValidPassword;

  const CustomPasswordTextField({
    super.key,
    required this.controller,
    this.labelText,
    this.hintText,
    this.allowCopyPaste = true,
    this.isDisabled = false,
    this.onChanged,
    this.onValidPassword,
  });

  @override
  State<CustomPasswordTextField> createState() =>
      _CustomPasswordTextFieldState();
}

class _CustomPasswordTextFieldState extends State<CustomPasswordTextField> {
  bool _showPassword = false;
  bool _isValid = false;

  // Validation flags
  bool _hasMinLength = false;
  bool _hasUppercase = false;
  bool _hasLowercase = false;
  bool _hasNumeric = false;
  bool _hasSpecialChar = false;

  static const String _specialCharPattern = r'[!@#$%^&*()_+\-=\[\]{};:|,.<>/?]';

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_validatePassword);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_validatePassword);
    super.dispose();
  }

  void _validatePassword() {
    final password = widget.controller.text;

    setState(() {
      _hasMinLength = password.length >= 8;
      _hasUppercase = password.contains(RegExp(r'[A-Z]'));
      _hasLowercase = password.contains(RegExp(r'[a-z]'));
      _hasNumeric = password.contains(RegExp(r'[0-9]'));
      _hasSpecialChar = password.contains(RegExp(_specialCharPattern));
    });

    final isValid =
        _hasMinLength &&
        _hasUppercase &&
        _hasLowercase &&
        _hasNumeric &&
        _hasSpecialChar;

    widget.onValidPassword?.call(isValid);
    setState(() => _isValid = isValid);
    widget.onChanged?.call(password);
  }

  void _togglePasswordVisibility() {
    if (!widget.isDisabled) {
      setState(() {
        _showPassword = !_showPassword;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.passwordFieldColorsFromContext(context);
    final hasError = widget.controller.text.isNotEmpty && !_isValid;
    final isValid = _isValid && widget.controller.text.isNotEmpty;
    final Color currentBorderColor = hasError
        ? colors.errorTextColor
        : isValid
        ? colors.successBorderColor
        : colors.borderColor;
    final Color currentFocusedBorderColor = hasError
        ? colors.errorTextColor
        : isValid
        ? colors.successBorderColor
        : colors.focusedBorderColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        if (widget.labelText != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              widget.labelText!,
              style: AppTextStyles.passwordLabel.copyWith(
                color: widget.isDisabled
                    ? colors.disabledTextColor
                    : colors.labelColor,
              ),
            ),
          ),

        // Password input field
        ConstrainedBox(
          constraints: const BoxConstraints(
            maxHeight: AppDimensions.textFieldHeight,
          ),
          child: TextField(
            controller: widget.controller,
            enabled: !widget.isDisabled,
            obscureText: !_showPassword,
            style: AppTextStyles.passwordInput.copyWith(
              color: widget.isDisabled
                  ? colors.disabledTextColor
                  : colors.textColor,
            ),
            cursorColor: colors.cursorColor,
            enableSuggestions: false,
            autocorrect: false,
            enableInteractiveSelection: widget.allowCopyPaste,
            contextMenuBuilder: widget.allowCopyPaste
                ? null
                : (context, editableTextState) => const SizedBox.shrink(),
            inputFormatters: widget.allowCopyPaste
                ? const []
                : const [_NoPasteFormatter()],
            decoration: InputDecoration(
              hintText: widget.hintText ?? 'Enter password',
              hintStyle: AppTextStyles.passwordHint.copyWith(
                color: colors.hintTextColor,
              ),
              filled: true,
              fillColor: widget.isDisabled
                  ? colors.disabledBackgroundColor
                  : colors.backgroundColor,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: currentBorderColor, width: 1),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: currentBorderColor, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(
                  color: currentFocusedBorderColor,
                  width: 2,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(
                  color: colors.disabledBorderColor,
                  width: 1,
                ),
              ),
              suffixIcon: _buildToggleIcon(colors),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Validation checklist
        _buildValidationChecklist(colors),
      ],
    );
  }

  Widget _buildToggleIcon(PasswordFieldColorScheme colors) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _togglePasswordVisibility,
          borderRadius: BorderRadius.circular(24),
          child: Icon(
            _showPassword ? Icons.visibility : Icons.visibility_off,
            color: widget.isDisabled
                ? colors.disabledBorderColor
                : colors.toggleIconColor,
            size: 20,
            semanticLabel: _showPassword ? 'Hide password' : 'Show password',
          ),
        ),
      ),
    );
  }

  Widget _buildValidationChecklist(PasswordFieldColorScheme colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildValidationItem(
          colors,
          'Minimum 8 characters',
          _hasMinLength,
          widget.controller.text.isNotEmpty,
        ),
        const SizedBox(height: 6),
        _buildValidationItem(
          colors,
          '1 uppercase letter',
          _hasUppercase,
          widget.controller.text.isNotEmpty,
        ),
        const SizedBox(height: 6),
        _buildValidationItem(
          colors,
          '1 lowercase letter',
          _hasLowercase,
          widget.controller.text.isNotEmpty,
        ),
        const SizedBox(height: 6),
        _buildValidationItem(
          colors,
          '1 numeric digit',
          _hasNumeric,
          widget.controller.text.isNotEmpty,
        ),
        const SizedBox(height: 6),
        _buildValidationItem(
          colors,
          '1 special character (! @ #  % ^ & *)',
          _hasSpecialChar,
          widget.controller.text.isNotEmpty,
        ),
      ],
    );
  }

  Widget _buildValidationItem(
    PasswordFieldColorScheme colors,
    String label,
    bool isValid,
    bool isActive,
  ) {
    Color getColor() {
      if (!isActive) {
        return colors.validationNeutralColor;
      }
      return isValid
          ? colors.validationValidColor
          : colors.validationInvalidColor;
    }

    IconData getIcon() {
      if (!isActive) {
        return Icons.circle_outlined;
      }
      return isValid ? Icons.check_circle : Icons.cancel;
    }

    return Row(
      children: [
        Icon(getIcon(), size: 16, color: getColor()),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.passwordValidation.copyWith(color: getColor()),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

/// Blocks multi-character insertions (common for paste) while allowing normal typing and deletion.
class _NoPasteFormatter extends TextInputFormatter {
  const _NoPasteFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final isDeletion = newValue.text.length < oldValue.text.length;
    if (isDeletion) return newValue;

    final selectionLength = oldValue.selection.end - oldValue.selection.start;
    final isSingleInsertion =
        newValue.text.length <= oldValue.text.length + 1 &&
        selectionLength <= 1;

    if (isSingleInsertion) return newValue;

    // Block likely paste/multi-char insertions
    return oldValue;
  }
}
