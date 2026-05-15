import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// A reusable component for multiple address input with dynamic add/remove functionality.
///
/// Features:
/// - Add/remove address blocks dynamically
/// - Required and optional fields with inline validation
/// - Address type dropdown (Home/Office/Other)
/// - Responsive design for mobile, tablet, and web
/// - Integrated with AppColors and AppTextStyles
/// - FlutterFlow compatible
class CustomMultipleAddressInput extends StatefulWidget {
  /// Initial list of addresses. Each address is a Map with keys:
  /// - type: String (Home/Office/Other)
  /// - line1: String (required)
  /// - line2: String (optional)
  /// - city: String (required)
  /// - state: String (required)
  /// - country: String (required)
  /// - pincode: String (required)
  final List<Map<String, String>>? initialAddresses;

  /// Callback triggered when the address list changes
  final ValueChanged<List<Map<String, String>>> onChanged;

  /// Whether the component is disabled
  final bool isDisabled;

  /// Optional maximum number of addresses allowed
  final int? maxAddresses;

  /// Label text for the component
  final String? labelText;

  const CustomMultipleAddressInput({
    super.key,
    this.initialAddresses,
    required this.onChanged,
    this.isDisabled = false,
    this.maxAddresses,
    this.labelText,
  });

  @override
  State<CustomMultipleAddressInput> createState() =>
      _CustomMultipleAddressInputState();
}

class _CustomMultipleAddressInputState
    extends State<CustomMultipleAddressInput> {
  late List<Map<String, String>> _addresses;
  final Map<int, Map<String, String>> _errors = {};
  static const List<String> _addressTypes = ['Home', 'Office', 'Other'];

  @override
  void initState() {
    super.initState();
    _initializeAddresses();
  }

  @override
  void didUpdateWidget(CustomMultipleAddressInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialAddresses != oldWidget.initialAddresses) {
      _initializeAddresses();
    }
  }

  void _initializeAddresses() {
    if (widget.initialAddresses != null &&
        widget.initialAddresses!.isNotEmpty) {
      _addresses = List<Map<String, String>>.from(
        widget.initialAddresses!.map((addr) => Map<String, String>.from(addr)),
      );
    } else {
      _addresses = [_createEmptyAddress()];
    }
    _errors.clear();
  }

  Map<String, String> _createEmptyAddress() {
    return {
      'type': 'Home',
      'line1': '',
      'line2': '',
      'city': '',
      'state': '',
      'country': '',
      'pincode': '',
    };
  }

  void _addAddress() {
    if (widget.isDisabled) return;
    if (widget.maxAddresses != null &&
        _addresses.length >= widget.maxAddresses!) {
      return;
    }

    setState(() {
      _addresses.add(_createEmptyAddress());
    });
    _notifyChanges();
  }

  void _removeAddress(int index) {
    if (widget.isDisabled) return;
    // Always keep at least one address
    if (_addresses.length <= 1) return;

    setState(() {
      _addresses.removeAt(index);
      _errors.remove(index);
      // Adjust error indices
      final Map<int, Map<String, String>> newErrors = {};
      _errors.forEach((key, value) {
        if (key > index) {
          newErrors[key - 1] = value;
        } else if (key < index) {
          newErrors[key] = value;
        }
      });
      _errors.clear();
      _errors.addAll(newErrors);
    });
    _notifyChanges();
  }

  void _updateAddress(int index, String field, String value) {
    if (widget.isDisabled) return;

    setState(() {
      _addresses[index][field] = value;
      _validateField(index, field, value);
    });
    _notifyChanges();
  }

  void _validateField(int index, String field, String value) {
    // Only validate required fields: line1, city, state, country, pincode
    final requiredFields = ['line1', 'city', 'state', 'country', 'pincode'];

    if (!requiredFields.contains(field)) {
      // Clear error if it's an optional field
      if (_errors[index] != null) {
        _errors[index]!.remove(field);
        if (_errors[index]!.isEmpty) {
          _errors.remove(index);
        }
      }
      return;
    }

    if (value.trim().isEmpty) {
      if (_errors[index] == null) {
        _errors[index] = {};
      }
      _errors[index]![field] = 'This field is required';
    } else {
      if (_errors[index] != null) {
        _errors[index]!.remove(field);
        if (_errors[index]!.isEmpty) {
          _errors.remove(index);
        }
      }
    }
  }

  void _notifyChanges() {
    widget.onChanged(_addresses);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.addressFieldColorsFromContext(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header with label and add button
        _buildHeader(colors),
        const SizedBox(height: 16),

        // Address blocks
        ..._addresses.asMap().entries.map((entry) {
          final index = entry.key;
          final address = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _buildAddressBlock(context, colors, index, address),
          );
        }),
      ],
    );
  }

  Widget _buildHeader(AddressFieldColorScheme colors) {
    final canAdd =
        !widget.isDisabled &&
        (widget.maxAddresses == null ||
            _addresses.length < widget.maxAddresses!);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (widget.labelText != null)
          Text(
            widget.labelText!,
            style: AppTextStyles.addressLabel.copyWith(
              color: widget.isDisabled
                  ? colors.disabledTextColor
                  : colors.labelColor,
            ),
          ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: canAdd ? _addAddress : null,
            borderRadius: BorderRadius.circular(24),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: canAdd
                      ? colors.addIconColor
                      : colors.disabledIconColor,
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.add,
                color: canAdd ? colors.addIconColor : colors.disabledIconColor,
                size: 24,
                semanticLabel: 'Add address',
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddressBlock(
    BuildContext context,
    AddressFieldColorScheme colors,
    int index,
    Map<String, String> address,
  ) {
    final canDelete = !widget.isDisabled && _addresses.length > 1;

    return Container(
      decoration: BoxDecoration(
        color: widget.isDisabled
            ? colors.disabledBackgroundColor
            : colors.containerBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.containerBorderColor, width: 1),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with address type dropdown and delete button
          Row(
            children: [
              Expanded(child: _buildTypeDropdown(colors, index, address)),
              const SizedBox(width: 12),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: canDelete ? () => _removeAddress(index) : null,
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    child: Icon(
                      Icons.delete_outline,
                      color: canDelete
                          ? colors.deleteIconColor
                          : colors.disabledIconColor,
                      size: 20,
                      semanticLabel: 'Delete address',
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Address Line 1 (required)
          _buildTextField(
            colors: colors,
            label: 'Address Line 1 *',
            value: address['line1'] ?? '',
            onChanged: (value) => _updateAddress(index, 'line1', value),
            error: _errors[index]?['line1'],
          ),
          const SizedBox(height: 12),

          // Address Line 2 (optional)
          _buildTextField(
            colors: colors,
            label: 'Address Line 2',
            value: address['line2'] ?? '',
            onChanged: (value) => _updateAddress(index, 'line2', value),
          ),
          const SizedBox(height: 12),

          // City (required)
          _buildTextField(
            colors: colors,
            label: 'City *',
            value: address['city'] ?? '',
            onChanged: (value) => _updateAddress(index, 'city', value),
            error: _errors[index]?['city'],
          ),
          const SizedBox(height: 12),

          // State (required)
          _buildTextField(
            colors: colors,
            label: 'State *',
            value: address['state'] ?? '',
            onChanged: (value) => _updateAddress(index, 'state', value),
            error: _errors[index]?['state'],
          ),
          const SizedBox(height: 12),

          // Country (required)
          _buildTextField(
            colors: colors,
            label: 'Country *',
            value: address['country'] ?? '',
            onChanged: (value) => _updateAddress(index, 'country', value),
            error: _errors[index]?['country'],
          ),
          const SizedBox(height: 12),

          // Pincode (required)
          _buildTextField(
            colors: colors,
            label: 'Pincode *',
            value: address['pincode'] ?? '',
            onChanged: (value) => _updateAddress(index, 'pincode', value),
            error: _errors[index]?['pincode'],
          ),
        ],
      ),
    );
  }

  Widget _buildTypeDropdown(
    AddressFieldColorScheme colors,
    int index,
    Map<String, String> address,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Address Type',
          style: AppTextStyles.addressLabel.copyWith(
            color: widget.isDisabled
                ? colors.disabledTextColor
                : colors.labelColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: widget.isDisabled
                ? colors.disabledBackgroundColor
                : colors.dropdownBackgroundColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: widget.isDisabled
                  ? colors.disabledBorderColor
                  : colors.dropdownBorderColor,
              width: 1,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: address['type'] ?? 'Home',
              isExpanded: true,
              icon: Icon(
                Icons.arrow_drop_down,
                color: widget.isDisabled
                    ? colors.disabledIconColor
                    : colors.dropdownIconColor,
              ),
              style: AppTextStyles.addressDropdown.copyWith(
                color: widget.isDisabled
                    ? colors.disabledTextColor
                    : colors.dropdownTextColor,
              ),
              dropdownColor: colors.dropdownBackgroundColor,
              items: _addressTypes.map((String type) {
                return DropdownMenuItem<String>(value: type, child: Text(type));
              }).toList(),
              onChanged: widget.isDisabled
                  ? null
                  : (String? newValue) {
                      if (newValue != null) {
                        _updateAddress(index, 'type', newValue);
                      }
                    },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required AddressFieldColorScheme colors,
    required String label,
    required String value,
    required ValueChanged<String> onChanged,
    String? error,
  }) {
    final hasError = error != null && error.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.addressLabel.copyWith(
            color: widget.isDisabled
                ? colors.disabledTextColor
                : colors.labelColor,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: TextEditingController(text: value)
            ..selection = TextSelection.collapsed(offset: value.length),
          enabled: !widget.isDisabled,
          style: AppTextStyles.addressInput.copyWith(
            color: widget.isDisabled
                ? colors.disabledTextColor
                : colors.textColor,
          ),
          cursorColor: colors.cursorColor,
          decoration: InputDecoration(
            hintText: 'Enter $label',
            hintStyle: AppTextStyles.addressHint.copyWith(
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
              borderSide: BorderSide(
                color: hasError ? colors.errorTextColor : colors.borderColor,
                width: 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: hasError ? colors.errorTextColor : colors.borderColor,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: hasError
                    ? colors.errorTextColor
                    : colors.focusedBorderColor,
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
          ),
          onChanged: onChanged,
        ),
        if (hasError) ...[
          const SizedBox(height: 4),
          Text(
            error,
            style: AppTextStyles.addressError.copyWith(
              color: colors.errorTextColor,
            ),
          ),
        ],
      ],
    );
  }
}
