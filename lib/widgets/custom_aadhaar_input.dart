import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// Reusable Aadhaar input component (4-4-4) with internal validation.
/// - Stateless public API; state handled internally for FlutterFlow compatibility.
/// - Mulish typography via AppTextStyles; colors via AppColors only.
class CustomAadhaarInput extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final bool isDisabled;
  final bool allowCopyPaste;
  final bool autoFocus;
  final String? labelText;
  final String? errorText;

  const CustomAadhaarInput({
    super.key,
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
    final colors = AppColors.aadhaarColorsFromContext(context);
    final media = MediaQuery.of(context);
    final isMobile = media.size.width < 600;

    return Semantics(
      label: labelText ?? 'Aadhaar input',
      enabled: !isDisabled,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (labelText != null) ...[
                Text(
                  labelText!,
                  style: AppTextStyles.aadhaarLabel.copyWith(
                    color: isDisabled
                        ? colors.disabledTextColor
                        : colors.textColor,
                  ),
                ),
                SizedBox(height: isMobile ? 8 : 12),
              ],
              _AadhaarInputInternal(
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

class _AadhaarInputInternal extends StatefulWidget {
  final AadhaarFieldColorScheme colors;
  final bool isDisabled;
  final bool allowCopyPaste;
  final bool autoFocus;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  const _AadhaarInputInternal({
    required this.colors,
    required this.isDisabled,
    required this.allowCopyPaste,
    required this.autoFocus,
    required this.errorText,
    required this.onChanged,
    required this.onCompleted,
  });

  @override
  State<_AadhaarInputInternal> createState() => _AadhaarInputInternalState();
}

class _AadhaarInputInternalState extends State<_AadhaarInputInternal> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(3, (_) => TextEditingController());
    _focusNodes = List.generate(3, (_) => FocusNode());

    if (widget.autoFocus && !widget.isDisabled) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _focusNodes.first.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(3, (index) {
            final padding = index == 1
                ? const EdgeInsets.symmetric(horizontal: 4)
                : EdgeInsets.zero;
            return Expanded(
              child: Padding(
                padding: padding,
                child: _buildSegmentField(index),
              ),
            );
          }),
        ),
        if (_errorText != null) ...[
          const SizedBox(height: 8),
          Text(
            _errorText!,
            style: AppTextStyles.aadhaarError.copyWith(
              color: widget.colors.errorTextColor,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSegmentField(int index) {
    final controller = _controllers[index];
    final focusNode = _focusNodes[index];

    Widget field = TextField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.number,
      textCapitalization: TextCapitalization.none,
      readOnly: widget.isDisabled,
      enabled: !widget.isDisabled,
      textAlign: TextAlign.center,
      maxLength: 4,
      maxLengthEnforcement: MaxLengthEnforcement.none,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      enableInteractiveSelection: widget.allowCopyPaste,
      contextMenuBuilder: widget.allowCopyPaste
          ? null
          : (context, state) => const SizedBox.shrink(),
      cursorColor: widget.colors.cursorColor,
      style: AppTextStyles.aadhaarInput.copyWith(
        color: widget.isDisabled
            ? widget.colors.disabledTextColor
            : widget.colors.textColor,
      ),
      decoration: InputDecoration(
        counterText: '',
        isDense: false,
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        filled: true,
        fillColor: widget.isDisabled
            ? widget.colors.disabledBackgroundColor
            : widget.colors.backgroundColor,
        hintText: '0000',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: widget.colors.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: widget.colors.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: widget.colors.focusedBorderColor,
            width: 2,
          ),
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
          borderSide: BorderSide(color: widget.colors.errorTextColor, width: 2),
        ),
      ),
      onChanged: (value) => _onSegmentChanged(index, value),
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

  void _onSegmentChanged(int index, String rawValue) {
    if (widget.isDisabled) return;
    final digits = _digitsOnly(rawValue);
    final segments = List<String>.generate(
      3,
      (i) => i == index ? digits : _digitsOnly(_controllers[i].text),
    );
    final combined = segments.join();
    _applyCombinedDigits(combined, activeIndex: index);
  }

  void _applyCombinedDigits(String digits, {required int activeIndex}) {
    if (widget.isDisabled) return;
    final cleaned = _digitsOnly(digits);
    final limitedLength = cleaned.length > 12 ? 12 : cleaned.length;
    final limited = cleaned.substring(0, limitedLength);
    final padded = limited.padRight(12);
    final s1 = padded.substring(0, 4).trimRight();
    final s2 = padded.substring(4, 8).trimRight();
    final s3 = padded.substring(8, 12).trimRight();

    final chunks = [s1, s2, s3];
    for (var i = 0; i < 3; i++) {
      final chunk = chunks[i];
      if (_controllers[i].text != chunk) {
        _controllers[i].text = chunk;
      }
      _controllers[i].selection = TextSelection.collapsed(offset: chunk.length);
    }

    // Focus advance
    if (_controllers[activeIndex].text.length == 4 && activeIndex < 2) {
      _focusNodes[activeIndex + 1].requestFocus();
    }
    if (limited.length == 12) {
      _focusNodes.last.requestFocus();
    }

    _validateAndEmit();
  }

  KeyEventResult _handleKeyEvent(KeyEvent event, int index) {
    if (widget.isDisabled) return KeyEventResult.ignored;
    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      final controller = _controllers[index];
      if (controller.text.isEmpty && index > 0) {
        _focusNodes[index - 1].requestFocus();
        final prev = _controllers[index - 1];
        if (prev.text.isNotEmpty) {
          prev.text = prev.text.substring(0, prev.text.length - 1);
          prev.selection = TextSelection.collapsed(offset: prev.text.length);
        }
        _validateAndEmit();
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  void _validateAndEmit() {
    final aadhaar = _controllers.map((c) => c.text).join();
    final isComplete = _isValidAadhaar(aadhaar);

    if (aadhaar.isNotEmpty && !isComplete) {
      _setError(widget.errorText ?? 'Enter 12-digit Aadhaar (4-4-4)');
    } else {
      _clearError();
    }

    widget.onChanged?.call(aadhaar);

    if (isComplete) {
      widget.onCompleted?.call(aadhaar);
    }
  }

  bool _isValidAadhaar(String value) {
    if (value.length != 12) return false;
    if (!_passesChecksum(value)) return false;
    return true;
  }

  bool _passesChecksum(String value) {
    // Placeholder for Verhoeff checksum; always true for now.
    return true;
  }

  String _digitsOnly(String input) {
    return input.replaceAll(RegExp(r'[^0-9]'), '');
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
