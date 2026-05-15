import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// Reusable PAN input component with 4-3-3 format (AAAA-A12-34C).
/// - Stateless API surface; state handled internally for FlutterFlow compatibility.
/// - Uses ICICI design system: AppColors & AppTextStyles only.
class CustomPANInput extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final ValueChanged<bool>? onValidationChanged;
  final bool isDisabled;
  final bool allowCopyPaste;
  final bool autoFocus;
  final String? labelText;
  final String? errorText;

  const CustomPANInput({
    super.key,
    this.onChanged,
    this.onCompleted,
    this.onValidationChanged,
    this.isDisabled = false,
    this.allowCopyPaste = true,
    this.autoFocus = true,
    this.labelText,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.panColorsFromContext(context);
    final media = MediaQuery.of(context);
    final isMobile = media.size.width < 600;

    return Semantics(
      label: labelText ?? 'PAN input',
      enabled: !isDisabled,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (labelText != null) ...[
                Text(
                  labelText!,
                  style: AppTextStyles.panLabel.copyWith(
                    color: isDisabled
                        ? colors.disabledTextColor
                        : colors.textColor,
                  ),
                ),
                SizedBox(height: isMobile ? 8 : 12),
              ],
              _PANInputInternal(
                colors: colors,
                isDisabled: isDisabled,
                allowCopyPaste: allowCopyPaste,
                autoFocus: autoFocus,
                errorText: errorText,
                onChanged: onChanged,
                onCompleted: onCompleted,
                onValidationChanged: onValidationChanged,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PANInputInternal extends StatefulWidget {
  final PANFieldColorScheme colors;
  final bool isDisabled;
  final bool allowCopyPaste;
  final bool autoFocus;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final ValueChanged<bool>? onValidationChanged;

  const _PANInputInternal({
    required this.colors,
    required this.isDisabled,
    required this.allowCopyPaste,
    required this.autoFocus,
    required this.errorText,
    required this.onChanged,
    required this.onCompleted,
    required this.onValidationChanged,
  });

  @override
  State<_PANInputInternal> createState() => _PANInputInternalState();
}

class _PANInputInternalState extends State<_PANInputInternal> {
  late TextEditingController _alphabetController;
  late TextEditingController _numericController;
  late TextEditingController _alphabetFinalController;
  late FocusNode _alphabetFocus;
  late FocusNode _numericFocus;
  late FocusNode _alphabetFinalFocus;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _alphabetController = TextEditingController();
    _numericController = TextEditingController();
    _alphabetFinalController = TextEditingController();
    _alphabetFocus = FocusNode();
    _numericFocus = FocusNode();
    _alphabetFinalFocus = FocusNode();

    if (widget.autoFocus && !widget.isDisabled) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _alphabetFocus.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _alphabetController.dispose();
    _numericController.dispose();
    _alphabetFinalController.dispose();
    _alphabetFocus.dispose();
    _numericFocus.dispose();
    _alphabetFinalFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              flex: 4,
              child: _buildSegmentField(
                controller: _alphabetController,
                focusNode: _alphabetFocus,
                nextFocus: _numericFocus,
                previousFocus: null,
                previousController: null,
                maxLength: 4,
                inputFormatter: FilteringTextInputFormatter.allow(
                  RegExp(r'[A-Za-z]'),
                ),
                hintText: 'AAAA',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 3,
              child: _buildSegmentField(
                controller: _numericController,
                focusNode: _numericFocus,
                nextFocus: _alphabetFinalFocus,
                previousFocus: _alphabetFocus,
                previousController: _alphabetController,
                maxLength: 3,
                inputFormatter: FilteringTextInputFormatter.allow(
                  RegExp(r'[A-Za-z0-9]'),
                ),
                hintText: 'A12',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 3,
              child: _buildSegmentField(
                controller: _alphabetFinalController,
                focusNode: _alphabetFinalFocus,
                nextFocus: null,
                previousFocus: _numericFocus,
                previousController: _numericController,
                maxLength: 3,
                inputFormatter: FilteringTextInputFormatter.allow(
                  RegExp(r'[A-Za-z0-9]'),
                ),
                hintText: '34C',
              ),
            ),
          ],
        ),
        if (_errorText != null) ...[
          const SizedBox(height: 8),
          Text(
            _errorText!,
            style: AppTextStyles.panError.copyWith(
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
    required TextInputFormatter inputFormatter,
    required String hintText,
  }) {
    final isDisabled = widget.isDisabled;

    Widget field = TextField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: hintText.contains(RegExp(r'[0-9]'))
          ? TextInputType.number
          : TextInputType.text,
      textCapitalization: TextCapitalization.characters,
      readOnly: isDisabled,
      enabled: !isDisabled,
      textAlign: TextAlign.center,
      maxLength: maxLength,
      maxLengthEnforcement: MaxLengthEnforcement.none,
      inputFormatters: [inputFormatter],
      enableInteractiveSelection: widget.allowCopyPaste,
      contextMenuBuilder: widget.allowCopyPaste
          ? null
          : (context, state) => const SizedBox.shrink(),
      cursorColor: widget.colors.cursorColor,
      style: AppTextStyles.panInput.copyWith(
        color: isDisabled
            ? widget.colors.disabledTextColor
            : widget.colors.textColor,
      ),
      decoration: InputDecoration(
        counterText: '',
        isDense: false,
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        filled: true,
        hintText: hintText,
        fillColor: isDisabled
            ? widget.colors.disabledBackgroundColor
            : widget.colors.backgroundColor,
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
      onChanged: (value) {
        // Force uppercase for all segments (alphanumeric allowed)
        final uppercase = value.toUpperCase();
        if (controller.text != uppercase) {
          controller.text = uppercase;
          controller.selection = TextSelection.collapsed(
            offset: uppercase.length,
          );
        }

        _handleFieldChange(controller, focusNode, nextFocus, maxLength);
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
      onKeyEvent: (node, event) => _handleKeyEvent(
        event,
        controller,
        focusNode,
        previousFocus,
        previousController,
      ),
      child: field,
    );
  }

  void _handleFieldChange(
    TextEditingController controller,
    FocusNode focusNode,
    FocusNode? nextFocus,
    int maxLength,
  ) {
    if (widget.isDisabled) return;

    // Check if field is full and move to next
    if (controller.text.length == maxLength) {
      if (nextFocus != null) {
        nextFocus.requestFocus();
      }
    }

    _validateAndEmit();
  }

  KeyEventResult _handleKeyEvent(
    KeyEvent event,
    TextEditingController controller,
    FocusNode focusNode,
    FocusNode? previousFocus,
    TextEditingController? previousController,
  ) {
    if (widget.isDisabled) return KeyEventResult.ignored;

    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }

    // Backspace handling
    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      if (controller.text.isEmpty && previousFocus != null) {
        previousFocus.requestFocus();
        if (previousController != null) {
          previousController.text = '';
        }
        _validateAndEmit();
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  void _validateAndEmit() {
    final pan = _collectPAN();
    final isComplete = _isPANValid(pan);

    if (pan.isNotEmpty && !isComplete) {
      _setError(widget.errorText ?? 'PAN format: AAAA-A12-34C');
    } else {
      _clearError();
    }

    widget.onChanged?.call(pan);
    widget.onValidationChanged?.call(isComplete);

    if (isComplete) {
      widget.onCompleted?.call(pan);
    }
  }

  String _collectPAN() {
    return '${_alphabetController.text}${_numericController.text}${_alphabetFinalController.text}';
  }

  bool _isPANValid(String pan) {
    if (pan.length != 10) return false;
    final regex = RegExp(r'^[A-Z]{4}[A-Z0-9]{3}[A-Z0-9]{3}$');
    return regex.hasMatch(pan);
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
