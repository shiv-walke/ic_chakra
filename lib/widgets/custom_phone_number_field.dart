import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// Reusable phone number input with segmented fields and country code dropdown.
/// - Stateless API surface; state handled internally for FlutterFlow compatibility.
/// - Uses ICICI design system: AppColors & AppTextStyles only.
class CustomPhoneNumberField extends StatelessWidget {
  final String? countryCode;
  final List<String> countryCodeList;
  final ValueChanged<String>? onChanged;
  final bool isDisabled;
  final bool allowCopyPaste;
  final String? labelText;
  final String? errorText;

  const CustomPhoneNumberField({
    super.key,
    this.countryCode,
    this.countryCodeList = const ['+91', '+1', '+44'],
    this.onChanged,
    this.isDisabled = false,
    this.allowCopyPaste = true,
    this.labelText,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.phoneFieldColorsFromContext(context);
    final media = MediaQuery.of(context);
    final isMobile = media.size.width < 600;

    return Semantics(
      label: labelText ?? 'Phone number input',
      enabled: !isDisabled,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final spacing = isMobile ? 8.0 : 12.0;
          final verticalPadding = isMobile ? 12.0 : 14.0;
          final horizontalPadding = isMobile ? 12.0 : 14.0;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (labelText != null) ...[
                Text(
                  labelText!,
                  style: AppTextStyles.phoneFieldLabel.copyWith(
                    color: isDisabled
                        ? colors.disabledTextColor
                        : colors.labelColor,
                  ),
                ),
                SizedBox(height: isMobile ? 6 : 8),
              ],
              _PhoneNumberFieldInput(
                colors: colors,
                countryCode: countryCode,
                countryCodeList: countryCodeList,
                onChanged: onChanged,
                isDisabled: isDisabled,
                allowCopyPaste: allowCopyPaste,
                errorText: errorText,
                spacing: spacing,
                verticalPadding: verticalPadding,
                horizontalPadding: horizontalPadding,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PhoneNumberFieldInput extends StatefulWidget {
  final PhoneFieldColorScheme colors;
  final String? countryCode;
  final List<String> countryCodeList;
  final ValueChanged<String>? onChanged;
  final bool isDisabled;
  final bool allowCopyPaste;
  final String? errorText;
  final double spacing;
  final double verticalPadding;
  final double horizontalPadding;

  const _PhoneNumberFieldInput({
    required this.colors,
    required this.countryCode,
    required this.countryCodeList,
    required this.onChanged,
    required this.isDisabled,
    required this.allowCopyPaste,
    required this.errorText,
    required this.spacing,
    required this.verticalPadding,
    required this.horizontalPadding,
  });

  @override
  State<_PhoneNumberFieldInput> createState() => _PhoneNumberFieldInputState();
}

class _PhoneNumberFieldInputState extends State<_PhoneNumberFieldInput> {
  late TextEditingController _firstController;
  late TextEditingController _secondController;
  late TextEditingController _thirdController;
  late FocusNode _firstFocus;
  late FocusNode _secondFocus;
  late FocusNode _thirdFocus;
  late String _selectedCountryCode;
  String? _errorText;
  bool _isUpdating = false;

  List<String> get _countryCodes {
    if (widget.countryCodeList.isNotEmpty) {
      return widget.countryCodeList;
    }
    return const ['+91', '+1', '+44'];
  }

  @override
  void initState() {
    super.initState();
    _firstController = TextEditingController();
    _secondController = TextEditingController();
    _thirdController = TextEditingController();
    _firstFocus = FocusNode();
    _secondFocus = FocusNode();
    _thirdFocus = FocusNode();
    _selectedCountryCode = widget.countryCode ?? '+91';
    if (!_countryCodes.contains(_selectedCountryCode)) {
      _selectedCountryCode = '+91';
    }
  }

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    _thirdController.dispose();
    _firstFocus.dispose();
    _secondFocus.dispose();
    _thirdFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _buildCountryDropdown(),
            SizedBox(width: widget.spacing),
            _buildSegmentField(
              controller: _firstController,
              focusNode: _firstFocus,
              nextFocus: _secondFocus,
              previousFocus: null,
              maxLength: 3,
              onChanged: () => _handleChanged('first'),
            ),
            SizedBox(width: widget.spacing),
            _buildSegmentField(
              controller: _secondController,
              focusNode: _secondFocus,
              nextFocus: _thirdFocus,
              previousFocus: _firstFocus,
              previousController: _firstController,
              maxLength: 3,
              onChanged: () => _handleChanged('second'),
            ),
            SizedBox(width: widget.spacing),
            _buildSegmentField(
              controller: _thirdController,
              focusNode: _thirdFocus,
              nextFocus: null,
              previousFocus: _secondFocus,
              previousController: _secondController,
              maxLength: 4,
              onChanged: () => _handleChanged('third'),
            ),
          ],
        ),
        if (_errorText != null) ...[
          const SizedBox(height: 8),
          Text(
            _errorText!,
            style: AppTextStyles.phoneFieldError.copyWith(
              color: widget.colors.errorTextColor,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSegmentField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required FocusNode? nextFocus,
    required FocusNode? previousFocus,
    TextEditingController? previousController,
    required int maxLength,
    required VoidCallback onChanged,
  }) {
    final hasError = _errorText != null;
    final isValid =
        !hasError &&
        _collectDigits().replaceAll(RegExp(r'[^0-9]'), '').length == 10;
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

    Widget field = Focus(
      onKeyEvent: (node, event) {
        return _handleKeyEvent(
          event,
          controller,
          previousFocus,
          previousController,
        );
      },
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: TextInputType.number,
        readOnly: widget.isDisabled,
        enabled: !widget.isDisabled,
        enableInteractiveSelection: widget.allowCopyPaste,
        contextMenuBuilder: widget.allowCopyPaste
            ? null
            : (context, editableTextState) => const SizedBox.shrink(),
        maxLengthEnforcement: MaxLengthEnforcement.none,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        cursorColor: widget.colors.cursorColor,
        style: AppTextStyles.phoneFieldInput.copyWith(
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
          filled: true,
          hintText: List.generate(maxLength, (_) => '0').join(),
          hintStyle: AppTextStyles.phoneFieldHint.copyWith(
            color: widget.colors.hintTextColor,
          ),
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
        onChanged: (_) {
          _sanitizeAndDistribute();
          onChanged();
        },
        textInputAction: nextFocus != null
            ? TextInputAction.next
            : TextInputAction.done,
      ),
    );
    // Additional logic for handling copy/paste disabled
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
    return Expanded(child: field);
  }

  Widget _buildCountryDropdown() {
    final isDisabled = widget.isDisabled;
    final dropdownVerticalPadding = widget.verticalPadding - 2.0;
    final hasError = _errorText != null;
    final isValid =
        !hasError &&
        _collectDigits().replaceAll(RegExp(r'[^0-9]'), '').length == 10;
    final Color currentBorderColor = hasError
        ? widget.colors.errorTextColor
        : isValid
        ? widget.colors.successBorderColor
        : widget.colors.dropdownBorderColor;
    final Color currentFocusedBorderColor = hasError
        ? widget.colors.errorTextColor
        : isValid
        ? widget.colors.successBorderColor
        : widget.colors.focusedBorderColor;
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: 60,
        maxWidth: 130,
        minHeight: 48,
        maxHeight: 48,
      ),
      child: InputDecorator(
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            vertical: dropdownVerticalPadding,
            horizontal: widget.horizontalPadding,
          ),
          filled: true,
          fillColor: isDisabled
              ? widget.colors.disabledBackgroundColor
              : widget.colors.dropdownBackgroundColor,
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
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            isExpanded: true,
            value: _selectedCountryCode,
            icon: Icon(
              Icons.arrow_drop_down,
              color: isDisabled
                  ? widget.colors.dropdownDisabledColor
                  : widget.colors.dropdownIconColor,
            ),
            onChanged: isDisabled
                ? null
                : (value) {
                    if (value == null) return;
                    setState(() {
                      _selectedCountryCode = value;
                    });
                    _validateAndEmit();
                  },
            items: _countryCodes
                .map(
                  (code) => DropdownMenuItem<String>(
                    value: code,
                    child: Text(
                      code,
                      style: AppTextStyles.phoneFieldInput.copyWith(
                        color: isDisabled
                            ? widget.colors.dropdownDisabledColor
                            : widget.colors.dropdownTextColor,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  void _sanitizeAndDistribute() {
    if (_isUpdating) return;
    _isUpdating = true;

    final digits = _collectDigits();
    final cleaned = digits.replaceAll(RegExp(r'[^0-9]'), '');
    final limited = cleaned.length > 10 ? cleaned.substring(0, 10) : cleaned;

    final first = limited.length >= 3 ? limited.substring(0, 3) : limited;
    final second = limited.length >= 6
        ? limited.substring(3, 6)
        : (limited.length > 3 ? limited.substring(3) : '');
    final third = limited.length > 6 ? limited.substring(6) : '';

    // Preserve caret where the user is typing
    final firstOffset = _firstFocus.hasFocus
        ? _firstController.selection.extentOffset
        : null;
    final secondOffset = _secondFocus.hasFocus
        ? _secondController.selection.extentOffset
        : null;
    final thirdOffset = _thirdFocus.hasFocus
        ? _thirdController.selection.extentOffset
        : null;

    if (_firstController.text != first) {
      _firstController.value = TextEditingValue(
        text: first,
        selection: TextSelection.collapsed(
          offset: firstOffset == null
              ? first.length
              : firstOffset.clamp(0, first.length),
        ),
      );
    }

    if (_secondController.text != second) {
      _secondController.value = TextEditingValue(
        text: second,
        selection: TextSelection.collapsed(
          offset: secondOffset == null
              ? second.length
              : secondOffset.clamp(0, second.length),
        ),
      );
    }

    if (_thirdController.text != third) {
      _thirdController.value = TextEditingValue(
        text: third,
        selection: TextSelection.collapsed(
          offset: thirdOffset == null
              ? third.length
              : thirdOffset.clamp(0, third.length),
        ),
      );
    }

    _isUpdating = false;

    _applyAutoFocus(limited.length);
    _validateAndEmit();
  }

  void _handleChanged(String _) {
    // No-op; logic handled in _sanitizeAndDistribute.
  }

  String _collectDigits() {
    return '${_firstController.text}${_secondController.text}${_thirdController.text}';
  }

  void _applyAutoFocus(int length) {
    if (widget.isDisabled) return;
    if (length <= 3) {
      _firstFocus.requestFocus();
    } else if (length <= 6) {
      _secondFocus.requestFocus();
    } else {
      _thirdFocus.requestFocus();
    }
  }

  void _validateAndEmit() {
    final digits = _collectDigits();
    final cleaned = digits.replaceAll(RegExp(r'[^0-9]'), '');
    final isComplete = cleaned.length == 10;

    if (!isComplete && cleaned.isNotEmpty) {
      _setError(widget.errorText ?? 'Enter a 10-digit phone number');
    } else {
      _clearError();
    }

    widget.onChanged?.call('$_selectedCountryCode$cleaned');
  }

  void _setError(String message) {
    if (_errorText == message) return;
    setState(() => _errorText = message);
  }

  void _clearError() {
    if (_errorText == null) return;
    setState(() => _errorText = null);
  }

  KeyEventResult _handleKeyEvent(
    KeyEvent event,
    TextEditingController controller,
    FocusNode? previousFocus,
    TextEditingController? previousController,
  ) {
    if (widget.isDisabled) {
      return KeyEventResult.ignored;
    }

    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }

    if (event.logicalKey == LogicalKeyboardKey.backspace &&
        controller.text.isEmpty) {
      if (previousFocus != null) {
        previousFocus.requestFocus();
        if (previousController != null) {
          previousController.selection = TextSelection.collapsed(
            offset: previousController.text.length,
          );
        }
      }
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }
}

class _BlockPasteAction extends Action<PasteTextIntent> {
  @override
  Object? invoke(PasteTextIntent intent) => null;
}
