import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';
import '../config/dimensions.dart';

/// A reusable CustomDateTextField component for the application
///
/// Provides a read-only text field with date picker integration:
/// - Controlled by TextEditingController
/// - Open date picker on tap
/// - Flexible date range constraints
/// - Light/dark mode support
/// - Responsive design
/// - Full accessibility
/// - All colors from AppColors, all text styles from AppTextStyles
///
/// Controlled component - parent manages the controller and callbacks.
class CustomDateTextField extends StatelessWidget {
  /// TextEditingController to manage the date input
  final TextEditingController controller;

  /// Callback when date is selected
  /// Receives the selected DateTime
  final ValueChanged<DateTime> onDateSelected;

  /// Date format pattern (e.g., 'dd/MM/yyyy', 'yyyy-MM-dd')
  final String dateFormat;

  /// Whether to allow selecting past dates
  final bool allowPastDates;

  /// Whether to allow selecting future dates
  final bool allowFutureDates;

  /// Whether to start date range from today
  /// When true, sets minDate to today
  final bool startFromToday;

  /// Maximum date is X years before today (useful for age verification)
  /// e.g., 18 means maxDate = 18 years ago (for DOB fields requiring 18+ age)
  final int? yearsBeforeToday;

  /// Maximum date is X days before today
  /// e.g., 1 means maxDate = yesterday (exclude today)
  final int? daysBeforeToday;

  /// Optional label text displayed above the input
  final String? labelText;

  /// Optional hint text displayed inside the input
  final String? hintText;

  /// Whether the field is disabled
  final bool isDisabled;

  const CustomDateTextField({
    super.key,
    required this.controller,
    required this.onDateSelected,
    this.dateFormat = 'dd/MM/yyyy',
    this.allowPastDates = true,
    this.allowFutureDates = true,
    this.startFromToday = false,
    this.yearsBeforeToday,
    this.daysBeforeToday,
    this.labelText,
    this.hintText,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.dateTextFieldColorsFromContext(context);
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Semantics(
      enabled: !isDisabled,
      button: true,
      onTap: !isDisabled ? () => _openDatePicker(context) : null,
      label: labelText ?? 'Date picker',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Label if provided
          if (labelText != null) ...[
            Text(
              labelText!,
              style: AppTextStyles.dateTextFieldLabel.copyWith(
                color: isDisabled
                    ? colors.disabledTextColor
                    : colors.labelColor,
              ),
              textScaleFactor: MediaQuery.of(context).textScaleFactor,
            ),
            SizedBox(height: isMobile ? 6 : 8),
          ],

          // Input field
          LayoutBuilder(
            builder: (context, constraints) {
              final hasValue = controller.text.isNotEmpty;
              final currentBorderColor = hasValue
                  ? colors.inputSuccessBorderColor
                  : colors.inputBorderColor;
              final currentFocusedBorderColor = hasValue
                  ? colors.inputSuccessBorderColor
                  : colors.inputFocusedBorderColor;
              return GestureDetector(
                onTap: isDisabled ? null : () => _openDatePicker(context),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxHeight: AppDimensions.textFieldHeight,
                  ),
                  child: TextField(
                    controller: TextEditingController(
                      text: controller.text.isEmpty
                          ? ''
                          : _formatDate(
                              _parseDate(controller.text) ?? DateTime.now(),
                            ),
                    )..selection = TextSelection.collapsed(offset: 0),
                    readOnly: true,
                    enabled: !isDisabled,
                    style: AppTextStyles.dateTextFieldInput.copyWith(
                      color: isDisabled
                          ? colors.disabledTextColor
                          : colors.inputTextColor,
                    ),
                    cursorColor: colors.cursorColor,
                    decoration: InputDecoration(
                      hintText: hintText,
                      hintStyle: AppTextStyles.dateTextFieldHint.copyWith(
                        color: colors.inputHintTextColor,
                      ),
                      filled: true,
                      fillColor: isDisabled
                          ? colors.disabledBackgroundColor
                          : colors.inputBackgroundColor,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Icon(
                          Icons.calendar_today,
                          color: isDisabled
                              ? colors.disabledIconColor
                              : colors.iconColor,
                          size: isMobile ? 20 : 22,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: isDisabled
                              ? colors.disabledBorderColor
                              : currentBorderColor,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: isDisabled
                              ? colors.disabledBorderColor
                              : currentBorderColor,
                          width: 1,
                        ),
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
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 12 : 14,
                        vertical: isMobile ? 12 : 14,
                      ),
                      isDense: false,
                      constraints: BoxConstraints(
                        minHeight: isMobile ? 44 : 48,
                      ),
                    ),
                    onTap: isDisabled ? null : () => _openDatePicker(context),
                    maxLines: 1,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  /// Calculate the minimum allowed date
  DateTime _calculateMinDate() {
    final now = DateTime.now();

    // If startFromToday is true, minDate is today
    if (startFromToday) {
      return DateTime(now.year, now.month, now.day);
    }

    // If past dates not allowed, minDate is today
    if (!allowPastDates) {
      return DateTime(now.year, now.month, now.day);
    }

    // Allow past dates: set to a wide range (100 years ago)
    return DateTime(now.year - 100, now.month, now.day);
  }

  /// Calculate the maximum allowed date
  DateTime _calculateMaxDate() {
    final now = DateTime.now();

    // If yearsBeforeToday is specified, maxDate is X years ago
    if (yearsBeforeToday != null) {
      return DateTime(now.year - yearsBeforeToday!, now.month, now.day);
    }

    // If daysBeforeToday is specified, maxDate is X days ago
    if (daysBeforeToday != null) {
      return DateTime(now.year, now.month, now.day - daysBeforeToday!);
    }

    // If future dates not allowed, maxDate is today
    if (!allowFutureDates) {
      return DateTime(now.year, now.month, now.day);
    }

    // Allow future dates: set to a wide range (100 years from now)
    return DateTime(now.year + 100, now.month, now.day);
  }

  /// Format date using the specified dateFormat pattern
  /// Supports: yyyy, MM, dd patterns
  String _formatDate(DateTime date) {
    final year = date.year.toString();
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return dateFormat
        .replaceAll('yyyy', year)
        .replaceAll('MM', month)
        .replaceAll('dd', day);
  }

  /// Parse date string using DateTime.parse (ISO format)
  DateTime? _parseDate(String dateString) {
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Open the date picker
  Future<void> _openDatePicker(BuildContext context) async {
    if (isDisabled) return;

    final minDate = _calculateMinDate();
    final maxDate = _calculateMaxDate();

    // Parse initial date from controller if available
    DateTime? initialDate;
    if (controller.text.isNotEmpty) {
      try {
        initialDate = _parseDate(controller.text);
      } catch (e) {
        // If parsing fails, use today's date
        initialDate = DateTime.now();
      }
    } else {
      initialDate = DateTime.now();
    }

    // Fallback to today if parsing returned null
    initialDate = initialDate ?? DateTime.now();

    // Ensure initial date is within constraints
    if (initialDate.isBefore(minDate)) {
      initialDate = minDate;
    } else if (initialDate.isAfter(maxDate)) {
      initialDate = maxDate;
    }

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: minDate,
      lastDate: maxDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            inputDecorationTheme: InputDecorationTheme(
              contentPadding: const EdgeInsets.all(12),
            ),
          ),
          child: child ?? const SizedBox(),
        );
      },
    );

    if (selectedDate != null) {
      // Store date in ISO format (YYYY-MM-DD) for reliable parsing
      // This allows validation and comparison to work correctly
      final isoDate =
          '${selectedDate.year.toString().padLeft(4, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}';

      // Update the controller with ISO format
      controller.text = isoDate;

      // Trigger the callback
      onDateSelected(selectedDate);
    }
  }
}
