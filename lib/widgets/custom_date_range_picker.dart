import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';
import 'custom_date_text_field.dart';

/// A reusable DateRangePicker component for selecting date ranges
///
/// Provides:
/// - From date and to date fields using CustomDateTextField
/// - Automatic validation that from date <= to date
/// - Validation that both dates are selected
/// - Returns validation status via callback
/// - Responsive layout (vertical on mobile, horizontal on tablet/desktop)
/// - Light/dark mode support
/// - Full accessibility
/// - All colors from AppColors, all text styles from AppTextStyles
///
/// Controlled component - parent manages both controllers and callbacks.
/// Errors only show after user has interacted with at least one date field.
class CustomDateRangePicker extends StatefulWidget {
  /// TextEditingController for the from/start date
  final TextEditingController fromDateController;

  /// TextEditingController for the to/end date
  final TextEditingController toDateController;

  /// Callback when from date is selected
  final ValueChanged<DateTime>? onFromDateChanged;

  /// Callback when to date is selected
  final ValueChanged<DateTime>? onToDateChanged;

  /// Callback to report validation status (true = valid, false = invalid)
  /// Called whenever either date changes
  final ValueChanged<bool>? onValidationChanged;

  /// Date format pattern (e.g., 'dd/MM/yyyy', 'yyyy-MM-dd')
  final String dateFormat;

  /// Optional label for the from date field
  final String? fromLabel;

  /// Optional label for the to date field
  final String? toLabel;

  /// Optional hint text for from date field
  final String? fromHint;

  /// Optional hint text for to date field
  final String? toHint;

  /// Whether the entire date range picker is disabled
  final bool isDisabled;

  /// Custom error message to display
  /// If null, default validation error messages are shown
  final String? customErrorMessage;

  const CustomDateRangePicker({
    super.key,
    required this.fromDateController,
    required this.toDateController,
    this.onFromDateChanged,
    this.onToDateChanged,
    this.onValidationChanged,
    this.dateFormat = 'dd/MM/yyyy',
    this.fromLabel,
    this.toLabel,
    this.fromHint,
    this.toHint,
    this.isDisabled = false,
    this.customErrorMessage,
  });

  @override
  State<CustomDateRangePicker> createState() => _CustomDateRangePickerState();
}

class _CustomDateRangePickerState extends State<CustomDateRangePicker> {
  /// Track if user has interacted with dates
  bool _userHasInteracted = false;

  /// Get validation state
  /// Returns true if:
  /// 1. Both dates are selected (not empty)
  /// 2. From date <= To date
  /// Returns false otherwise
  Map<String, dynamic> _validateDateRange() {
    final fromEmpty = widget.fromDateController.text.isEmpty;
    final toEmpty = widget.toDateController.text.isEmpty;

    // Check if both dates are selected
    if (fromEmpty || toEmpty) {
      return {'isValid': false, 'error': 'Please select both dates'};
    }

    // Parse dates for comparison (dates are stored in ISO format)
    final fromDate = _parseDate(widget.fromDateController.text);
    final toDate = _parseDate(widget.toDateController.text);

    if (fromDate == null || toDate == null) {
      return {'isValid': false, 'error': 'Please select both dates'};
    }

    // Check if from date is not greater than to date
    if (fromDate.isAfter(toDate)) {
      return {
        'isValid': false,
        'error': 'From date must be before or equal to To date',
      };
    }

    // All validations passed
    return {'isValid': true, 'error': null};
  }

  /// Parse date string using DateTime.parse (ISO format)
  DateTime? _parseDate(String dateString) {
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.dateTextFieldColorsFromContext(context);
    final isMobile = MediaQuery.of(context).size.width < 600;

    // Get validation state
    final validationResult = _validateDateRange();
    final isValid = validationResult['isValid'] as bool;
    final errorMessage = validationResult['error'] as String?;

    // Trigger validation callback
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onValidationChanged?.call(isValid);
    });

    return Semantics(
      enabled: !widget.isDisabled,
      label: 'Date range picker',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Date fields container
          LayoutBuilder(
            builder: (context, constraints) {
              // Mobile: stack vertically
              if (isMobile) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // From Date Field
                    CustomDateTextField(
                      controller: widget.fromDateController,
                      onDateSelected: (date) {
                        _userHasInteracted = true;
                        widget.onFromDateChanged?.call(date);
                        // Trigger validation callback after date change
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          final updated = _validateDateRange();
                          widget.onValidationChanged?.call(
                            updated['isValid'] as bool,
                          );
                          setState(() {});
                        });
                      },
                      dateFormat: widget.dateFormat,
                      labelText: widget.fromLabel ?? 'From Date',
                      hintText: widget.fromHint,
                      isDisabled: widget.isDisabled,
                    ),
                    SizedBox(height: 16),
                    // To Date Field
                    CustomDateTextField(
                      controller: widget.toDateController,
                      onDateSelected: (date) {
                        _userHasInteracted = true;
                        widget.onToDateChanged?.call(date);
                        // Trigger validation callback after date change
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          final updated = _validateDateRange();
                          widget.onValidationChanged?.call(
                            updated['isValid'] as bool,
                          );
                          setState(() {});
                        });
                      },
                      dateFormat: widget.dateFormat,
                      labelText: widget.toLabel ?? 'To Date',
                      hintText: widget.toHint,
                      isDisabled: widget.isDisabled,
                    ),
                  ],
                );
              }

              // Tablet/Desktop: two columns
              return Row(
                children: [
                  Expanded(
                    child: CustomDateTextField(
                      controller: widget.fromDateController,
                      onDateSelected: (date) {
                        _userHasInteracted = true;
                        widget.onFromDateChanged?.call(date);
                        // Trigger validation callback after date change
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          final updated = _validateDateRange();
                          widget.onValidationChanged?.call(
                            updated['isValid'] as bool,
                          );
                          setState(() {});
                        });
                      },
                      dateFormat: widget.dateFormat,
                      labelText: widget.fromLabel ?? 'From Date',
                      hintText: widget.fromHint,
                      isDisabled: widget.isDisabled,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: CustomDateTextField(
                      controller: widget.toDateController,
                      onDateSelected: (date) {
                        _userHasInteracted = true;
                        widget.onToDateChanged?.call(date);
                        // Trigger validation callback after date change
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          final updated = _validateDateRange();
                          widget.onValidationChanged?.call(
                            updated['isValid'] as bool,
                          );
                          setState(() {});
                        });
                      },
                      dateFormat: widget.dateFormat,
                      labelText: widget.toLabel ?? 'To Date',
                      hintText: widget.toHint,
                      isDisabled: widget.isDisabled,
                    ),
                  ),
                ],
              );
            },
          ),

          // Error message display (only after user interaction and validation fails)
          if (_userHasInteracted && !isValid && errorMessage != null) ...[
            SizedBox(height: isMobile ? 10 : 12),
            Semantics(
              enabled: true,
              label: 'Validation error: $errorMessage',
              child: Row(
                children: [
                  Icon(
                    Icons.error_outline,
                    color: colors.errorTextColor,
                    size: isMobile ? 16 : 18,
                  ),
                  SizedBox(width: isMobile ? 8 : 10),
                  Expanded(
                    child: Text(
                      widget.customErrorMessage ?? errorMessage,
                      style: AppTextStyles.formError.copyWith(
                        color: colors.errorTextColor,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textScaleFactor: MediaQuery.of(context).textScaleFactor,
                    ),
                  ),
                ],
              ),
            ),
          ],

          // Success indicator when valid and user has interacted
          if (_userHasInteracted &&
              isValid &&
              widget.fromDateController.text.isNotEmpty &&
              widget.toDateController.text.isNotEmpty) ...[
            SizedBox(height: isMobile ? 10 : 12),
            Semantics(
              enabled: true,
              label: 'Date range valid',
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: Colors.green,
                    size: isMobile ? 16 : 18,
                  ),
                  SizedBox(width: isMobile ? 8 : 10),
                  Text(
                    'Valid date range selected',
                    style: AppTextStyles.formHelper.copyWith(
                      color: Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                    textScaleFactor: MediaQuery.of(context).textScaleFactor,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
