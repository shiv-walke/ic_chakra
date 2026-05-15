import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';
import '../config/dimensions.dart';
import '../models/dropdown_models.dart';

/// A reusable dropdown component with search support for ICICI Chakra.
///
/// Features:
/// - Single and multi-select modes
/// - Optional search filtering
/// - Validation support with error states
/// - Dynamic border colors (error, valid, normal)
/// - Overlay/modal display
/// - Responsive layout
/// - FlutterFlow compatible (controlled component)
///
/// Usage:
/// ```dart
/// CustomDropdown(
///   label: 'Select Country',
///   items: countryItems,
///   selectedValues: selectedCountries,
///   onChanged: (values) => setState(() => selectedCountries = values),
///   enableSearch: true,
///   isMultiSelect: false,
/// )
/// ```
class CustomDropdown extends StatefulWidget {
  /// Label displayed above the dropdown
  final String label;

  /// List of dropdown items
  final List<DropdownItem> items;

  /// Currently selected values (always a list, even for single select)
  final List<String> selectedValues;

  /// Callback when selection changes
  final ValueChanged<List<String>> onChanged;

  /// Hint text when no item is selected
  final String? hint;

  /// Error text displayed below dropdown
  final String? errorText;

  /// Whether the dropdown is enabled
  final bool enabled;

  /// Whether to show search field
  final bool enableSearch;

  /// Placeholder text for search field
  final String? searchHint;

  /// Whether to allow multiple selections
  final bool isMultiSelect;

  /// Maximum width constraint
  final double? maxWidth;

  /// Whether to show required indicator (*)
  final bool isRequired;

  const CustomDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.selectedValues,
    required this.onChanged,
    this.hint,
    this.errorText,
    this.enabled = true,
    this.enableSearch = false,
    this.searchHint,
    this.isMultiSelect = false,
    this.maxWidth,
    this.isRequired = false,
  });

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    if (mounted) {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    }
  }

  void _showDropdownOverlay() {
    if (!widget.enabled) return;

    _focusNode.requestFocus();

    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (BuildContext context) {
        return _DropdownOverlay(
          items: widget.items,
          selectedValues: widget.selectedValues,
          onChanged: (values) {
            widget.onChanged(values);
            if (!widget.isMultiSelect) {
              Navigator.of(context).pop();
            }
          },
          enableSearch: widget.enableSearch,
          searchHint: widget.searchHint ?? 'Search...',
          isMultiSelect: widget.isMultiSelect,
        );
      },
    ).then((_) {
      _focusNode.unfocus();
    });
  }

  String _getDisplayText() {
    if (widget.selectedValues.isEmpty) {
      return widget.hint ?? 'Select ${widget.label}';
    }

    if (widget.isMultiSelect) {
      // Return empty for multi-select since we'll show chips
      return '';
    }

    final selectedItem = widget.items.firstWhere(
      (item) => item.value == widget.selectedValues.first,
      orElse: () => DropdownItem(label: '', value: ''),
    );
    return selectedItem.label;
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.dropdownColorsFromContext(context);

    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;
    final isValid = !hasError && widget.selectedValues.isNotEmpty;

    final currentBorderColor = hasError
        ? colors.errorTextColor
        : isValid
        ? colors.successBorderColor
        : _isFocused
        ? colors.focusedBorderColor
        : colors.borderColor;

    final currentBackgroundColor = widget.enabled
        ? colors.backgroundColor
        : colors.disabledBackgroundColor;

    final currentTextColor = widget.enabled
        ? (widget.selectedValues.isEmpty
              ? colors.hintTextColor
              : colors.textColor)
        : colors.disabledTextColor;

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: widget.maxWidth ?? double.infinity),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Label
          Row(
            children: [
              Text(
                widget.label,
                style: AppTextStyles.dropdownLabel.copyWith(
                  color: hasError ? colors.errorTextColor : colors.labelColor,
                ),
              ),
              if (widget.isRequired)
                Text(
                  ' *',
                  style: AppTextStyles.dropdownLabel.copyWith(
                    color: colors.errorTextColor,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),

          // Dropdown field
          GestureDetector(
            onTap: _showDropdownOverlay,
            child: Focus(
              focusNode: _focusNode,
              child: Container(
                constraints: BoxConstraints(
                  minHeight: AppDimensions.textFieldHeight,
                ),
                decoration: BoxDecoration(
                  color: currentBackgroundColor,
                  border: Border.all(
                    color: currentBorderColor,
                    width: _isFocused ? 2 : 1,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: widget.isMultiSelect && widget.selectedValues.isNotEmpty
                    ? Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: [
                          ...widget.selectedValues.map((value) {
                            final item = widget.items.firstWhere(
                              (i) => i.value == value,
                              orElse: () =>
                                  DropdownItem(label: value, value: value),
                            );
                            return Container(
                              decoration: BoxDecoration(
                                color: colors.selectedItemBackgroundColor,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: colors.selectedItemColor,
                                  width: 1,
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    item.label,
                                    style: AppTextStyles.dropdownChip.copyWith(
                                      color: colors.selectedItemColor,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  GestureDetector(
                                    onTap: () {
                                      final newValues = widget.selectedValues
                                          .where((v) => v != value)
                                          .toList();
                                      widget.onChanged(newValues);
                                    },
                                    child: Icon(
                                      Icons.close,
                                      size: 14,
                                      color: colors.selectedItemColor,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                          if (widget.selectedValues.isNotEmpty)
                            GestureDetector(
                              onTap: _showDropdownOverlay,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4,
                                ),
                                child: Icon(
                                  Icons.add_circle_outline,
                                  size: 20,
                                  color: colors.dropdownIconColor,
                                ),
                              ),
                            ),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            child: Text(
                              _getDisplayText(),
                              style:
                                  (widget.selectedValues.isEmpty
                                          ? AppTextStyles.dropdownHint
                                          : AppTextStyles.dropdownValue)
                                      .copyWith(color: currentTextColor),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Icon(
                            _isFocused
                                ? Icons.arrow_drop_up
                                : Icons.arrow_drop_down,
                            color: widget.enabled
                                ? colors.dropdownIconColor
                                : colors.disabledTextColor,
                            size: 24,
                          ),
                        ],
                      ),
              ),
            ),
          ),

          // Error text
          if (hasError) ...[
            const SizedBox(height: 4),
            Text(
              widget.errorText!,
              style: AppTextStyles.dropdownError.copyWith(
                color: colors.errorTextColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Overlay widget that displays the dropdown items
class _DropdownOverlay extends StatefulWidget {
  final List<DropdownItem> items;
  final List<String> selectedValues;
  final ValueChanged<List<String>> onChanged;
  final bool enableSearch;
  final String searchHint;
  final bool isMultiSelect;

  const _DropdownOverlay({
    required this.items,
    required this.selectedValues,
    required this.onChanged,
    required this.enableSearch,
    required this.searchHint,
    required this.isMultiSelect,
  });

  @override
  State<_DropdownOverlay> createState() => _DropdownOverlayState();
}

class _DropdownOverlayState extends State<_DropdownOverlay> {
  final TextEditingController _searchController = TextEditingController();
  List<DropdownItem> _filteredItems = [];
  late List<String> _localSelectedValues;

  @override
  void initState() {
    super.initState();
    // Initialize local selected values from parent for multi-select
    _localSelectedValues = List.from(widget.selectedValues);
    _filteredItems = widget.items;
    _searchController.addListener(_filterItems);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterItems);
    _searchController.dispose();
    super.dispose();
  }

  void _filterItems() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredItems = widget.items
          .where((item) => item.label.toLowerCase().contains(query))
          .toList();
    });
  }

  void _toggleSelection(String value) {
    List<String> newValues;

    if (widget.isMultiSelect) {
      if (_localSelectedValues.contains(value)) {
        newValues = _localSelectedValues.where((v) => v != value).toList();
      } else {
        newValues = [..._localSelectedValues, value];
      }
      // Update local state and trigger UI rebuild
      setState(() {
        _localSelectedValues = newValues;
      });
      // Notify parent in real-time for multi-select
      widget.onChanged(newValues);
    } else {
      newValues = [value];
      // For single select, notify parent and close
      widget.onChanged(newValues);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.dropdownColorsFromContext(context);
    final screenHeight = MediaQuery.of(context).size.height;
    final maxHeight = screenHeight * 0.6;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Container(
        constraints: BoxConstraints(maxHeight: maxHeight, maxWidth: 400),
        decoration: BoxDecoration(
          color: colors.overlayBackgroundColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: colors.shadowColor,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Search field
            if (widget.enableSearch) ...[
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _searchController,
                  style: AppTextStyles.dropdownSearch.copyWith(
                    color: colors.textColor,
                  ),
                  decoration: InputDecoration(
                    hintText: widget.searchHint,
                    hintStyle: AppTextStyles.dropdownSearch.copyWith(
                      color: colors.hintTextColor,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: colors.dropdownIconColor,
                      size: 20,
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(
                              Icons.clear,
                              color: colors.dropdownIconColor,
                              size: 20,
                            ),
                            onPressed: () {
                              _searchController.clear();
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: colors.searchBorderColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: colors.searchBorderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: colors.focusedBorderColor,
                        width: 2,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    isDense: true,
                  ),
                ),
              ),
              Divider(height: 1, color: colors.overlayBorderColor),
            ],

            // Items list
            Flexible(
              child: _filteredItems.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        'No items found',
                        style: AppTextStyles.dropdownItem.copyWith(
                          color: colors.hintTextColor,
                        ),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: _filteredItems.length,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemBuilder: (context, index) {
                        final item = _filteredItems[index];
                        final isSelected = widget.isMultiSelect
                            ? _localSelectedValues.contains(item.value)
                            : widget.selectedValues.contains(item.value);

                        return InkWell(
                          onTap: () => _toggleSelection(item.value),
                          child: Container(
                            color: isSelected
                                ? colors.selectedItemBackgroundColor
                                : Colors.transparent,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            child: Row(
                              children: [
                                if (widget.isMultiSelect) ...[
                                  Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? colors.checkboxColor
                                          : Colors.transparent,
                                      border: Border.all(
                                        color: isSelected
                                            ? colors.checkboxColor
                                            : colors.borderColor,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: isSelected
                                        ? const Icon(
                                            Icons.check,
                                            size: 14,
                                            color: Colors.white,
                                          )
                                        : null,
                                  ),
                                  const SizedBox(width: 12),
                                ],
                                Expanded(
                                  child: Text(
                                    item.label,
                                    style:
                                        (isSelected
                                                ? AppTextStyles
                                                      .dropdownItemSelected
                                                : AppTextStyles.dropdownItem)
                                            .copyWith(
                                              color: isSelected
                                                  ? colors.selectedItemColor
                                                  : colors.textColor,
                                            ),
                                  ),
                                ),
                                if (!widget.isMultiSelect && isSelected)
                                  Icon(
                                    Icons.check,
                                    color: colors.selectedItemColor,
                                    size: 20,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // Multi-select action buttons
            if (widget.isMultiSelect) ...[
              Divider(height: 1, color: colors.overlayBorderColor),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _localSelectedValues = [];
                        });
                        widget.onChanged([]);
                      },
                      child: Text(
                        'Clear',
                        style: AppTextStyles.dropdownValue.copyWith(
                          color: colors.labelColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.focusedBorderColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                      ),
                      child: Text(
                        'Done',
                        style: AppTextStyles.dropdownValue.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
