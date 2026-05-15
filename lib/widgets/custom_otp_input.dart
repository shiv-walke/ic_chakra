import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// Reusable OTP input component with individual digit fields.
/// - Stateless API surface; state handled internally for FlutterFlow compatibility.
/// - Uses ICICI design system: AppColors & AppTextStyles only.
class CustomOTPInput extends StatelessWidget {
  final int length;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final bool isDisabled;
  final bool allowCopyPaste;
  final bool autoFocus;
  final String? labelText;
  final String? errorText;

  const CustomOTPInput({
    super.key,
    this.length = 6,
    this.onChanged,
    this.onCompleted,
    this.isDisabled = false,
    this.allowCopyPaste = true,
    this.autoFocus = true,
    this.labelText,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.otpColorsFromContext(context);
    final media = MediaQuery.of(context);
    final isMobile = media.size.width < 600;

    return Semantics(
      label: labelText ?? 'OTP input',
      enabled: !isDisabled,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (labelText != null) ...[
                Text(
                  labelText!,
                  style: AppTextStyles.otpLabel.copyWith(
                    color: isDisabled
                        ? colors.disabledTextColor
                        : colors.textColor,
                  ),
                ),
                SizedBox(height: isMobile ? 8 : 12),
              ],
              _OTPInputInternal(
                length: length,
                colors: colors,
                isDisabled: isDisabled,
                allowCopyPaste: allowCopyPaste,
                autoFocus: autoFocus,
                errorText: errorText,
                onChanged: onChanged,
                onCompleted: onCompleted,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _OTPInputInternal extends StatefulWidget {
  final int length;
  final OTPFieldColorScheme colors;
  final bool isDisabled;
  final bool allowCopyPaste;
  final bool autoFocus;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  const _OTPInputInternal({
    required this.length,
    required this.colors,
    required this.isDisabled,
    required this.allowCopyPaste,
    required this.autoFocus,
    required this.errorText,
    required this.onChanged,
    required this.onCompleted,
  });

  @override
  State<_OTPInputInternal> createState() => _OTPInputInternalState();
}

class _OTPInputInternalState extends State<_OTPInputInternal> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (_) => FocusNode());

    if (widget.autoFocus && !widget.isDisabled) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _focusNodes[0].requestFocus();
      });
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.length,
            (index) => Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: index < widget.length - 1 ? 4 : 0,
                ),
                child: _buildOTPField(index),
              ),
            ),
          ),
        ),
        if (_errorText != null) ...[
          const SizedBox(height: 8),
          Text(
            _errorText!,
            style: AppTextStyles.otpError.copyWith(
              color: widget.colors.errorTextColor,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildOTPField(int index) {
    final isDisabled = widget.isDisabled;
    final controller = _controllers[index];
    final focusNode = _focusNodes[index];

    Widget field = TextField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.number,
      readOnly: isDisabled,
      enabled: !isDisabled,
      textAlign: TextAlign.center,
      maxLength: 1,
      maxLengthEnforcement: MaxLengthEnforcement.none,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      enableInteractiveSelection: widget.allowCopyPaste,
      contextMenuBuilder: widget.allowCopyPaste
          ? null
          : (context, state) => const SizedBox.shrink(),
      cursorColor: widget.colors.cursorColor,
      style: AppTextStyles.otpInput.copyWith(
        color: isDisabled
            ? widget.colors.disabledTextColor
            : widget.colors.textColor,
      ),
      decoration: InputDecoration(
        counterText: '',
        isDense: false,
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        filled: true,
        fillColor: isDisabled
            ? widget.colors.disabledBackgroundColor
            : widget.colors.backgroundColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: widget.colors.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: widget.colors.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: widget.colors.focusedBorderColor,
            width: 2,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: widget.colors.disabledBorderColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: widget.colors.errorTextColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: widget.colors.errorTextColor, width: 2),
        ),
      ),
      onChanged: (value) {
        _handleFieldChange(index, value);
      },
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

    return Focus(
      onKeyEvent: (node, event) => _handleKeyEvent(event, index),
      child: field,
    );
  }

  void _handleFieldChange(int index, String value) {
    if (widget.isDisabled) return;

    // Filter to digits only
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');

    // Enforce max 1 digit
    if (digits.length > 1) {
      final paste = digits;
      _distributeDigits(paste);
      return;
    }

    // Update field
    if (_controllers[index].text != digits) {
      _controllers[index].text = digits;
    }

    // Move to next field if digit entered
    if (digits.isNotEmpty) {
      if (index < widget.length - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        // All filled, trigger completion
        _validateAndEmit();
      }
    }

    _validateAndEmit();
  }

  void _distributeDigits(String paste) {
    final digits = paste.replaceAll(RegExp(r'[^0-9]'), '');
    final limited = digits.length > widget.length
        ? digits.substring(0, widget.length)
        : digits;

    for (int i = 0; i < widget.length; i++) {
      if (i < limited.length) {
        _controllers[i].text = limited[i];
      } else {
        _controllers[i].text = '';
      }
    }

    // Move focus to next empty field or last field
    int focusIndex = limited.length;
    if (focusIndex >= widget.length) {
      focusIndex = widget.length - 1;
    }
    _focusNodes[focusIndex].requestFocus();

    _validateAndEmit();
  }

  KeyEventResult _handleKeyEvent(KeyEvent event, int index) {
    if (widget.isDisabled) return KeyEventResult.ignored;

    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }

    // Backspace handling
    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      if (_controllers[index].text.isEmpty && index > 0) {
        // Move to previous field
        _focusNodes[index - 1].requestFocus();
        _controllers[index - 1].text = '';
        _validateAndEmit();
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  void _validateAndEmit() {
    final otp = _collectOTP();
    final isComplete = otp.length == widget.length;

    if (!isComplete && otp.isNotEmpty) {
      _setError(widget.errorText ?? 'Enter all ${widget.length} digits');
    } else {
      _clearError();
    }

    widget.onChanged?.call(otp);

    if (isComplete) {
      widget.onCompleted?.call(otp);
    }
  }

  String _collectOTP() {
    return _controllers.map((c) => c.text).join();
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
