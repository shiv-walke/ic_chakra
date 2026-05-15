import 'package:flutter/material.dart';

/// Centralized color management for the application
/// Supports light and dark themes automatically
class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  // ==================== Alert Dialog Colors ====================

  /// Light mode colors for AlertDialog - ICICI Bank Theme
  static const _alertLightColors = AlertColorScheme(
    // Background colors
    backgroundColor: Color(0xFFFFFFFF),
    surfaceColor: Color(0xFFF8F9FB),

    // Text colors - ICICI Blue
    titleColor: Color(0xFF003DA5),
    messageColor: Color(0xFF424242),
    buttonTextColor: Color(0xFFFFFFFF),
    secondaryButtonTextColor: Color(0xFF003DA5),

    // Border and divider colors
    dividerColor: Color(0xFFE8E8E8),
    borderColor: Color(0xFFDDDDDD),

    // Button colors - ICICI Primary Orange
    primaryButtonColor: Color(0xFFE3530F),
    primaryButtonHoverColor: Color(0xFFE3530F),
    secondaryButtonColor: Color(0xFFF0F0F0),
    secondaryButtonHoverColor: Color(0xFFE0E0E0),

    // Loading and state colors
    loadingIndicatorColor: Color(0xFFE3530F),
    closeIconColor: Color(0xFF757575),

    // Shadow color
    shadowColor: Color(0x1A003DA5),
  );

  /// Dark mode colors for AlertDialog - ICICI Bank Theme
  static const _alertDarkColors = AlertColorScheme(
    // Background colors
    backgroundColor: Color(0xFF1A1A1A),
    surfaceColor: Color(0xFF121212),

    // Text colors
    titleColor: Color(0xFF64B5F6),
    messageColor: Color(0xFFBDBDBD),
    buttonTextColor: Color(0xFFFFFFFF),
    secondaryButtonTextColor: Color(0xFF64B5F6),

    // Border and divider colors
    dividerColor: Color(0xFF303030),
    borderColor: Color(0xFF424242),

    // Button colors - ICICI Orange
    primaryButtonColor: Color(0xFFE3530F),
    primaryButtonHoverColor: Color(0xFFE3530F),
    secondaryButtonColor: Color(0xFF303030),
    secondaryButtonHoverColor: Color(0xFF424242),

    // Loading and state colors
    loadingIndicatorColor: Color(0xFFE3530F),
    closeIconColor: Color(0xFFAAAAAA),

    // Shadow color
    shadowColor: Color(0x33003DA5),
  );

  /// Get alert colors based on brightness
  static AlertColorScheme getAlertColors(Brightness brightness) {
    return brightness == Brightness.light
        ? _alertLightColors
        : _alertDarkColors;
  }

  /// Convenience method to get colors from BuildContext
  static AlertColorScheme fromContext(BuildContext context) {
    return getAlertColors(Theme.of(context).brightness);
  }

  // ==================== Checkbox & Form Colors ====================

  /// Light mode colors for Form Components (Checkbox, Radio, etc.)
  static const _formLightColors = FormColorScheme(
    // Checkbox colors
    checkboxCheckedColor: Color(0xFFE3530F),
    checkboxUncheckedColor: Color(0xFFDDDDDD),
    checkboxDisabledColor: Color(0xFFE8E8E8),
    checkboxBorderColor: Color(0xFF757575),

    // Label colors
    labelColor: Color(0xFF1F2937),
    helperColor: Color(0xFF6B7280),
    errorColor: Color(0xFFDC2626),
    disabledColor: Color(0xFFA3A3A3),

    // Border colors
    borderColor: Color(0xFFDDDDDD),
    focusColor: Color(0xFFE3530F),
    errorBorderColor: Color(0xFFDC2626),

    // Background colors
    backgroundColor: Color(0xFFFFFFFF),
    disabledBackgroundColor: Color(0xFFF3F4F6),
  );

  /// Dark mode colors for Form Components
  static const _formDarkColors = FormColorScheme(
    // Checkbox colors
    checkboxCheckedColor: Color(0xFFE3530F),
    checkboxUncheckedColor: Color(0xFF424242),
    checkboxDisabledColor: Color(0xFF303030),
    checkboxBorderColor: Color(0xFF9CA3AF),

    // Label colors
    labelColor: Color(0xFFF3F4F6),
    helperColor: Color(0xFFBDBDBD),
    errorColor: Color(0xFFEF4444),
    disabledColor: Color(0xFF6B7280),

    // Border colors
    borderColor: Color(0xFF424242),
    focusColor: Color(0xFFE3530F),
    errorBorderColor: Color(0xFFEF4444),

    // Background colors
    backgroundColor: Color(0xFF1A1A1A),
    disabledBackgroundColor: Color(0xFF303030),
  );

  /// Get form colors based on brightness
  static FormColorScheme getFormColors(Brightness brightness) {
    return brightness == Brightness.light ? _formLightColors : _formDarkColors;
  }

  /// Convenience method to get form colors from BuildContext
  static FormColorScheme formColorsFromContext(BuildContext context) {
    return getFormColors(Theme.of(context).brightness);
  }

  // ==================== Button Colors ====================

  /// Light mode colors for ElevatedButton
  static const _buttonLightColors = ButtonColorScheme(
    // Primary button colors
    primaryButtonColor: Color(0xFFE3530F),
    primaryButtonHoverColor: Color(0xFFE3530F),
    primaryButtonPressedColor: Color(0xFFE3530F),
    primaryTextColor: Color(0xFFFFFFFF),

    // Disabled button colors
    disabledButtonColor: Color(0xFFE8E8E8),
    disabledTextColor: Color(0xFFA3A3A3),

    // Loading indicator color
    loadingIndicatorColor: Color(0xFFE3530F),
  );

  /// Dark mode colors for ElevatedButton
  static const _buttonDarkColors = ButtonColorScheme(
    // Primary button colors
    primaryButtonColor: Color(0xFFE3530F),
    primaryButtonHoverColor: Color(0xFFE3530F),
    primaryButtonPressedColor: Color(0xFFE3530F),
    primaryTextColor: Color(0xFFFFFFFF),

    // Disabled button colors
    disabledButtonColor: Color(0xFF303030),
    disabledTextColor: Color(0xFF6B7280),

    // Loading indicator color
    loadingIndicatorColor: Color(0xFFE3530F),
  );

  /// Get button colors based on brightness
  static ButtonColorScheme getButtonColors(Brightness brightness) {
    return brightness == Brightness.light
        ? _buttonLightColors
        : _buttonDarkColors;
  }

  /// Convenience method to get button colors from BuildContext
  static ButtonColorScheme buttonColorsFromContext(BuildContext context) {
    return getButtonColors(Theme.of(context).brightness);
  }

  // ==================== DateTextField Colors ====================

  /// Light mode colors for DateTextField
  static const _dateTextFieldLightColors = DateTextFieldColorScheme(
    // Input field colors
    inputBackgroundColor: Color(0xFFFFFFFF),
    inputBorderColor: Color(0xFFDDDDDD),
    inputFocusedBorderColor: Color(0xFFE3530F),
    inputSuccessBorderColor: Color(0xFF16A34A),
    inputTextColor: Color(0xFF1F2937),
    inputHintTextColor: Color(0xFF9CA3AF),

    // Label colors
    labelColor: Color(0xFF1F2937),
    helperTextColor: Color(0xFF6B7280),
    errorTextColor: Color(0xFFDC2626),

    // Disabled state colors
    disabledBackgroundColor: Color(0xFFF3F4F6),
    disabledBorderColor: Color(0xFFE5E7EB),
    disabledTextColor: Color(0xFFA3A3A3),

    // Icon color
    iconColor: Color(0xFFE3530F),
    disabledIconColor: Color(0xFFA3A3A3),

    // Cursor and selection colors
    cursorColor: Color(0xFFE3530F),
    selectionColor: Color(0xFFE3530F),
  );

  /// Dark mode colors for DateTextField
  static const _dateTextFieldDarkColors = DateTextFieldColorScheme(
    // Input field colors
    inputBackgroundColor: Color(0xFF1A1A1A),
    inputBorderColor: Color(0xFF424242),
    inputFocusedBorderColor: Color(0xFFE3530F),
    inputSuccessBorderColor: Color(0xFF22C55E),
    inputTextColor: Color(0xFFF3F4F6),
    inputHintTextColor: Color(0xFF9CA3AF),

    // Label colors
    labelColor: Color(0xFFF3F4F6),
    helperTextColor: Color(0xFFBDBDBD),
    errorTextColor: Color(0xFFEF4444),

    // Disabled state colors
    disabledBackgroundColor: Color(0xFF303030),
    disabledBorderColor: Color(0xFF424242),
    disabledTextColor: Color(0xFF6B7280),

    // Icon color
    iconColor: Color(0xFFE3530F),
    disabledIconColor: Color(0xFF6B7280),

    // Cursor and selection colors
    cursorColor: Color(0xFFE3530F),
    selectionColor: Color(0xFFE3530F),
  );

  /// Get DateTextField colors based on brightness
  static DateTextFieldColorScheme getDateTextFieldColors(
    Brightness brightness,
  ) {
    return brightness == Brightness.light
        ? _dateTextFieldLightColors
        : _dateTextFieldDarkColors;
  }

  /// Convenience method to get DateTextField colors from BuildContext
  static DateTextFieldColorScheme dateTextFieldColorsFromContext(
    BuildContext context,
  ) {
    return getDateTextFieldColors(Theme.of(context).brightness);
  }

  // ==================== TextField Colors ====================

  /// Light mode colors for generic TextField
  static const _textFieldLightColors = TextFieldColorScheme(
    backgroundColor: Color(0xFFFFFFFF),
    borderColor: Color(0xFFDDDDDD),
    focusedBorderColor: Color(0xFFE3530F),
    successBorderColor: Color(0xFF16A34A),
    textColor: Color(0xFF1F2937),
    hintTextColor: Color(0xFF9CA3AF),
    labelColor: Color(0xFF1F2937),
    errorTextColor: Color(0xFFDC2626),
    disabledBackgroundColor: Color(0xFFF3F4F6),
    disabledBorderColor: Color(0xFFE5E7EB),
    disabledTextColor: Color(0xFFA3A3A3),
    cursorColor: Color(0xFFE3530F),
    selectionColor: Color(0x33E3530F),
  );

  /// Dark mode colors for generic TextField
  static const _textFieldDarkColors = TextFieldColorScheme(
    backgroundColor: Color(0xFF1A1A1A),
    borderColor: Color(0xFF424242),
    focusedBorderColor: Color(0xFFE3530F),
    successBorderColor: Color(0xFF22C55E),
    textColor: Color(0xFFF3F4F6),
    hintTextColor: Color(0xFF9CA3AF),
    labelColor: Color(0xFFF3F4F6),
    errorTextColor: Color(0xFFEF4444),
    disabledBackgroundColor: Color(0xFF303030),
    disabledBorderColor: Color(0xFF424242),
    disabledTextColor: Color(0xFF6B7280),
    cursorColor: Color(0xFFE3530F),
    selectionColor: Color(0x33E3530F),
  );

  /// Get TextField colors based on brightness
  static TextFieldColorScheme getTextFieldColors(Brightness brightness) {
    return brightness == Brightness.light
        ? _textFieldLightColors
        : _textFieldDarkColors;
  }

  /// Convenience method to get TextField colors from BuildContext
  static TextFieldColorScheme textFieldColorsFromContext(BuildContext context) {
    return getTextFieldColors(Theme.of(context).brightness);
  }

  // ==================== PhoneNumber Field Colors ====================

  /// Light mode colors for PhoneNumber input
  static const _phoneFieldLightColors = PhoneFieldColorScheme(
    backgroundColor: Color(0xFFFFFFFF),
    borderColor: Color(0xFFDDDDDD),
    focusedBorderColor: Color(0xFFE3530F),
    successBorderColor: Color(0xFF16A34A),
    textColor: Color(0xFF1F2937),
    hintTextColor: Color(0xFF9CA3AF),
    labelColor: Color(0xFF1F2937),
    errorTextColor: Color(0xFFDC2626),
    disabledBackgroundColor: Color(0xFFF3F4F6),
    disabledBorderColor: Color(0xFFE5E7EB),
    disabledTextColor: Color(0xFFA3A3A3),
    cursorColor: Color(0xFFE3530F),
    selectionColor: Color(0x33E3530F),
    dropdownBackgroundColor: Color(0xFFFFFFFF),
    dropdownBorderColor: Color(0xFFDDDDDD),
    dropdownTextColor: Color(0xFF1F2937),
    dropdownIconColor: Color(0xFFE3530F),
    dropdownDisabledColor: Color(0xFFA3A3A3),
  );

  /// Dark mode colors for PhoneNumber input
  static const _phoneFieldDarkColors = PhoneFieldColorScheme(
    backgroundColor: Color(0xFF1A1A1A),
    borderColor: Color(0xFF424242),
    focusedBorderColor: Color(0xFFE3530F),
    successBorderColor: Color(0xFF22C55E),
    textColor: Color(0xFFF3F4F6),
    hintTextColor: Color(0xFF9CA3AF),
    labelColor: Color(0xFFF3F4F6),
    errorTextColor: Color(0xFFEF4444),
    disabledBackgroundColor: Color(0xFF303030),
    disabledBorderColor: Color(0xFF424242),
    disabledTextColor: Color(0xFF6B7280),
    cursorColor: Color(0xFFE3530F),
    selectionColor: Color(0x33E3530F),
    dropdownBackgroundColor: Color(0xFF1A1A1A),
    dropdownBorderColor: Color(0xFF424242),
    dropdownTextColor: Color(0xFFF3F4F6),
    dropdownIconColor: Color(0xFFE3530F),
    dropdownDisabledColor: Color(0xFF6B7280),
  );

  /// Get PhoneNumber field colors based on brightness
  static PhoneFieldColorScheme getPhoneFieldColors(Brightness brightness) {
    return brightness == Brightness.light
        ? _phoneFieldLightColors
        : _phoneFieldDarkColors;
  }

  /// Convenience method to get PhoneNumber colors from BuildContext
  static PhoneFieldColorScheme phoneFieldColorsFromContext(
    BuildContext context,
  ) {
    return getPhoneFieldColors(Theme.of(context).brightness);
  }

  // ==================== OTP Field Colors ====================

  /// Light mode colors for OTP input
  static const _otpLightColors = OTPFieldColorScheme(
    backgroundColor: Color(0xFFFFFFFF),
    borderColor: Color(0xFFDDDDDD),
    focusedBorderColor: Color(0xFFE3530F),
    textColor: Color(0xFF1F2937),
    cursorColor: Color(0xFFE3530F),
    errorTextColor: Color(0xFFDC2626),
    disabledBackgroundColor: Color(0xFFF3F4F6),
    disabledBorderColor: Color(0xFFE5E7EB),
    disabledTextColor: Color(0xFFA3A3A3),
    selectionColor: Color(0x33E3530F),
  );

  /// Dark mode colors for OTP input
  static const _otpDarkColors = OTPFieldColorScheme(
    backgroundColor: Color(0xFF1A1A1A),
    borderColor: Color(0xFF424242),
    focusedBorderColor: Color(0xFFE3530F),
    textColor: Color(0xFFF3F4F6),
    cursorColor: Color(0xFFE3530F),
    errorTextColor: Color(0xFFEF4444),
    disabledBackgroundColor: Color(0xFF303030),
    disabledBorderColor: Color(0xFF424242),
    disabledTextColor: Color(0xFF6B7280),
    selectionColor: Color(0x33E3530F),
  );

  /// Get OTP field colors based on brightness
  static OTPFieldColorScheme getOTPColors(Brightness brightness) {
    return brightness == Brightness.light ? _otpLightColors : _otpDarkColors;
  }

  /// Convenience method to get OTP colors from BuildContext
  static OTPFieldColorScheme otpColorsFromContext(BuildContext context) {
    return getOTPColors(Theme.of(context).brightness);
  }

  // ==================== PAN Field Colors ====================

  /// Light mode colors for PAN input
  static const _panLightColors = PANFieldColorScheme(
    backgroundColor: Color(0xFFFFFFFF),
    borderColor: Color(0xFFDDDDDD),
    focusedBorderColor: Color(0xFFE3530F),
    textColor: Color(0xFF1F2937),
    cursorColor: Color(0xFFE3530F),
    errorTextColor: Color(0xFFDC2626),
    disabledBackgroundColor: Color(0xFFF3F4F6),
    disabledBorderColor: Color(0xFFE5E7EB),
    disabledTextColor: Color(0xFFA3A3A3),
    selectionColor: Color(0x33E3530F),
  );

  /// Dark mode colors for PAN input
  static const _panDarkColors = PANFieldColorScheme(
    backgroundColor: Color(0xFF1A1A1A),
    borderColor: Color(0xFF424242),
    focusedBorderColor: Color(0xFFE3530F),
    textColor: Color(0xFFF3F4F6),
    cursorColor: Color(0xFFE3530F),
    errorTextColor: Color(0xFFEF4444),
    disabledBackgroundColor: Color(0xFF303030),
    disabledBorderColor: Color(0xFF424242),
    disabledTextColor: Color(0xFF6B7280),
    selectionColor: Color(0x33E3530F),
  );

  /// Get PAN field colors based on brightness
  static PANFieldColorScheme getPANColors(Brightness brightness) {
    return brightness == Brightness.light ? _panLightColors : _panDarkColors;
  }

  /// Convenience method to get PAN colors from BuildContext
  static PANFieldColorScheme panColorsFromContext(BuildContext context) {
    return getPANColors(Theme.of(context).brightness);
  }

  // ==================== Aadhaar Field Colors ====================

  static const _aadhaarLightColors = AadhaarFieldColorScheme(
    backgroundColor: Color(0xFFFFFFFF),
    borderColor: Color(0xFFB0BEC5),
    focusedBorderColor: Color(0xFFE3530F),
    textColor: Color(0xFF1F2933),
    cursorColor: Color(0xFFE3530F),
    errorTextColor: Color(0xFFD32F2F),
    disabledBackgroundColor: Color(0xFFF5F7FA),
    disabledBorderColor: Color(0xFFE0E0E0),
    disabledTextColor: Color(0xFF9E9E9E),
    selectionColor: Color(0x1AE3530F),
  );

  static const _aadhaarDarkColors = AadhaarFieldColorScheme(
    backgroundColor: Color(0xFF1E1E1E),
    borderColor: Color(0xFF404040),
    focusedBorderColor: Color(0xFFE3530F),
    textColor: Color(0xFFE0E0E0),
    cursorColor: Color(0xFFE3530F),
    errorTextColor: Color(0xFFEF9A9A),
    disabledBackgroundColor: Color(0xFF2A2A2A),
    disabledBorderColor: Color(0xFF3A3A3A),
    disabledTextColor: Color(0xFF9E9E9E),
    selectionColor: Color(0x33E3530F),
  );

  static AadhaarFieldColorScheme getAadhaarColors(Brightness brightness) {
    return brightness == Brightness.light
        ? _aadhaarLightColors
        : _aadhaarDarkColors;
  }

  static AadhaarFieldColorScheme aadhaarColorsFromContext(
    BuildContext context,
  ) {
    return getAadhaarColors(Theme.of(context).brightness);
  }

  // ==================== Address Field Colors ====================

  static const _addressFieldLightColors = AddressFieldColorScheme(
    containerBackgroundColor: Color(0xFFFFFFFF),
    containerBorderColor: Color(0xFFDDDDDD),
    backgroundColor: Color(0xFFFFFFFF),
    borderColor: Color(0xFFDDDDDD),
    focusedBorderColor: Color(0xFFE3530F),
    textColor: Color(0xFF1F2937),
    hintTextColor: Color(0xFF9CA3AF),
    labelColor: Color(0xFF1F2937),
    errorTextColor: Color(0xFFDC2626),
    disabledBackgroundColor: Color(0xFFF3F4F6),
    disabledBorderColor: Color(0xFFE5E7EB),
    disabledTextColor: Color(0xFFA3A3A3),
    cursorColor: Color(0xFFE3530F),
    selectionColor: Color(0x33E3530F),
    addIconColor: Color(0xFFE3530F),
    deleteIconColor: Color(0xFFDC2626),
    disabledIconColor: Color(0xFFA3A3A3),
    dropdownBackgroundColor: Color(0xFFFFFFFF),
    dropdownBorderColor: Color(0xFFDDDDDD),
    dropdownTextColor: Color(0xFF1F2937),
    dropdownIconColor: Color(0xFFE3530F),
  );

  static const _addressFieldDarkColors = AddressFieldColorScheme(
    containerBackgroundColor: Color(0xFF1A1A1A),
    containerBorderColor: Color(0xFF424242),
    backgroundColor: Color(0xFF1A1A1A),
    borderColor: Color(0xFF424242),
    focusedBorderColor: Color(0xFFE3530F),
    textColor: Color(0xFFF3F4F6),
    hintTextColor: Color(0xFF9CA3AF),
    labelColor: Color(0xFFF3F4F6),
    errorTextColor: Color(0xFFEF4444),
    disabledBackgroundColor: Color(0xFF303030),
    disabledBorderColor: Color(0xFF424242),
    disabledTextColor: Color(0xFF6B7280),
    cursorColor: Color(0xFFE3530F),
    selectionColor: Color(0x33E3530F),
    addIconColor: Color(0xFFE3530F),
    deleteIconColor: Color(0xFFEF4444),
    disabledIconColor: Color(0xFF6B7280),
    dropdownBackgroundColor: Color(0xFF1A1A1A),
    dropdownBorderColor: Color(0xFF424242),
    dropdownTextColor: Color(0xFFF3F4F6),
    dropdownIconColor: Color(0xFFE3530F),
  );

  static AddressFieldColorScheme getAddressFieldColors(Brightness brightness) {
    return brightness == Brightness.light
        ? _addressFieldLightColors
        : _addressFieldDarkColors;
  }

  static AddressFieldColorScheme addressFieldColorsFromContext(
    BuildContext context,
  ) {
    return getAddressFieldColors(Theme.of(context).brightness);
  }

  // ==================== Chip Colors ====================

  static const _chipLightColors = ChipColorScheme(
    backgroundColor: Color(0xFFF7F7F7),
    borderColor: Color(0xFFE5E7EB),
    textColor: Color(0xFF1F2937),
    removeIconColor: Color(0xFFE3530F),
    disabledBackgroundColor: Color(0xFFF3F4F6),
    disabledBorderColor: Color(0xFFE5E7EB),
    disabledTextColor: Color(0xFFA3A3A3),
    disabledRemoveIconColor: Color(0xFFA3A3A3),
  );

  static const _chipDarkColors = ChipColorScheme(
    backgroundColor: Color(0xFF1F1F1F),
    borderColor: Color(0xFF424242),
    textColor: Color(0xFFF3F4F6),
    removeIconColor: Color(0xFFE3530F),
    disabledBackgroundColor: Color(0xFF2A2A2A),
    disabledBorderColor: Color(0xFF3A3A3A),
    disabledTextColor: Color(0xFF6B7280),
    disabledRemoveIconColor: Color(0xFF6B7280),
  );

  static ChipColorScheme getChipColors(Brightness brightness) {
    return brightness == Brightness.light ? _chipLightColors : _chipDarkColors;
  }

  static ChipColorScheme chipColorsFromContext(BuildContext context) {
    return getChipColors(Theme.of(context).brightness);
  }

  // ==================== Radio Button Colors ====================

  static const _radioLightColors = RadioButtonColorScheme(
    activeColor: Color(0xFFE3530F),
    inactiveColor: Color(0xFF9CA3AF),
    disabledColor: Color(0xFFA3A3A3),
    labelColor: Color(0xFF1F2937),
    disabledLabelColor: Color(0xFFA3A3A3),
    errorColor: Color(0xFFDC2626),
  );

  static const _radioDarkColors = RadioButtonColorScheme(
    activeColor: Color(0xFFE3530F),
    inactiveColor: Color(0xFFBDBDBD),
    disabledColor: Color(0xFF6B7280),
    labelColor: Color(0xFFF3F4F6),
    disabledLabelColor: Color(0xFF6B7280),
    errorColor: Color(0xFFEF4444),
  );

  static RadioButtonColorScheme getRadioColors(Brightness brightness) {
    return brightness == Brightness.light
        ? _radioLightColors
        : _radioDarkColors;
  }

  static RadioButtonColorScheme radioColorsFromContext(BuildContext context) {
    return getRadioColors(Theme.of(context).brightness);
  }

  // ==================== Tab Bar Colors ====================

  static const _tabBarLightColors = TabBarColorScheme(
    backgroundColor: Color(0xFFFFFFFF),
    activeTabTextColor: Color(0xFFE3530F),
    inactiveTabTextColor: Color(0xFF757575),
    indicatorColor: Color(0xFFE3530F),
    dividerColor: Color(0xFFE8E8E8),
    disabledTabTextColor: Color(0xFFA3A3A3),
  );

  static const _tabBarDarkColors = TabBarColorScheme(
    backgroundColor: Color(0xFF1A1A1A),
    activeTabTextColor: Color(0xFFE3530F),
    inactiveTabTextColor: Color(0xFFBDBDBD),
    indicatorColor: Color(0xFFE3530F),
    dividerColor: Color(0xFF303030),
    disabledTabTextColor: Color(0xFF6B7280),
  );

  static TabBarColorScheme getTabBarColors(Brightness brightness) {
    return brightness == Brightness.light
        ? _tabBarLightColors
        : _tabBarDarkColors;
  }

  static TabBarColorScheme tabBarColorsFromContext(BuildContext context) {
    return getTabBarColors(Theme.of(context).brightness);
  }

  // ==================== Password Field Colors ====================

  static const _passwordFieldLightColors = PasswordFieldColorScheme(
    backgroundColor: Color(0xFFFFFFFF),
    borderColor: Color(0xFFDDDDDD),
    focusedBorderColor: Color(0xFFE3530F),
    successBorderColor: Color(0xFF16A34A),
    textColor: Color(0xFF1F2937),
    hintTextColor: Color(0xFF9CA3AF),
    labelColor: Color(0xFF1F2937),
    errorTextColor: Color(0xFFDC2626),
    disabledBackgroundColor: Color(0xFFF3F4F6),
    disabledBorderColor: Color(0xFFE5E7EB),
    disabledTextColor: Color(0xFFA3A3A3),
    cursorColor: Color(0xFFE3530F),
    toggleIconColor: Color(0xFF757575),
    validationValidColor: Color(0xFF16A34A),
    validationInvalidColor: Color(0xFFDC2626),
    validationNeutralColor: Color(0xFF9CA3AF),
  );

  static const _passwordFieldDarkColors = PasswordFieldColorScheme(
    backgroundColor: Color(0xFF1A1A1A),
    borderColor: Color(0xFF424242),
    focusedBorderColor: Color(0xFFE3530F),
    successBorderColor: Color(0xFF22C55E),
    textColor: Color(0xFFF3F4F6),
    hintTextColor: Color(0xFF9CA3AF),
    labelColor: Color(0xFFF3F4F6),
    errorTextColor: Color(0xFFEF4444),
    disabledBackgroundColor: Color(0xFF303030),
    disabledBorderColor: Color(0xFF424242),
    disabledTextColor: Color(0xFF6B7280),
    cursorColor: Color(0xFFE3530F),
    toggleIconColor: Color(0xFFBDBDBD),
    validationValidColor: Color(0xFF22C55E),
    validationInvalidColor: Color(0xFFEF4444),
    validationNeutralColor: Color(0xFFBDBDBD),
  );

  static PasswordFieldColorScheme getPasswordFieldColors(
    Brightness brightness,
  ) {
    return brightness == Brightness.light
        ? _passwordFieldLightColors
        : _passwordFieldDarkColors;
  }

  static PasswordFieldColorScheme passwordFieldColorsFromContext(
    BuildContext context,
  ) {
    return getPasswordFieldColors(Theme.of(context).brightness);
  }

  // ==================== Dropdown Colors ====================

  /// Light mode colors for Dropdown
  static const _dropdownLightColors = DropdownColorScheme(
    backgroundColor: Color(0xFFFFFFFF),
    borderColor: Color(0xFFDDDDDD),
    focusedBorderColor: Color(0xFFE3530F),
    successBorderColor: Color(0xFF16A34A),
    textColor: Color(0xFF1F2937),
    hintTextColor: Color(0xFF9CA3AF),
    labelColor: Color(0xFF1F2937),
    errorTextColor: Color(0xFFDC2626),
    disabledBackgroundColor: Color(0xFFF3F4F6),
    disabledBorderColor: Color(0xFFE5E7EB),
    disabledTextColor: Color(0xFFA3A3A3),
    dropdownIconColor: Color(0xFFE3530F),
    overlayBackgroundColor: Color(0xFFFFFFFF),
    overlayBorderColor: Color(0xFFDDDDDD),
    overlayItemHoverColor: Color(0xFFF3F4F6),
    selectedItemColor: Color(0xFFE3530F),
    selectedItemBackgroundColor: Color(0xFFFEF3E2),
    searchBackgroundColor: Color(0xFFFFFFFF),
    searchBorderColor: Color(0xFFDDDDDD),
    checkboxColor: Color(0xFFE3530F),
    shadowColor: Color(0x1A000000),
  );

  /// Dark mode colors for Dropdown
  static const _dropdownDarkColors = DropdownColorScheme(
    backgroundColor: Color(0xFF1A1A1A),
    borderColor: Color(0xFF424242),
    focusedBorderColor: Color(0xFFE3530F),
    successBorderColor: Color(0xFF22C55E),
    textColor: Color(0xFFF3F4F6),
    hintTextColor: Color(0xFF9CA3AF),
    labelColor: Color(0xFFF3F4F6),
    errorTextColor: Color(0xFFEF4444),
    disabledBackgroundColor: Color(0xFF303030),
    disabledBorderColor: Color(0xFF424242),
    disabledTextColor: Color(0xFF6B7280),
    dropdownIconColor: Color(0xFFE3530F),
    overlayBackgroundColor: Color(0xFF1A1A1A),
    overlayBorderColor: Color(0xFF424242),
    overlayItemHoverColor: Color(0xFF303030),
    selectedItemColor: Color(0xFFE3530F),
    selectedItemBackgroundColor: Color(0xFF2A1A10),
    searchBackgroundColor: Color(0xFF1A1A1A),
    searchBorderColor: Color(0xFF424242),
    checkboxColor: Color(0xFFE3530F),
    shadowColor: Color(0x33000000),
  );

  /// Get dropdown colors based on brightness
  static DropdownColorScheme getDropdownColors(Brightness brightness) {
    return brightness == Brightness.light
        ? _dropdownLightColors
        : _dropdownDarkColors;
  }

  /// Convenience method to get dropdown colors from BuildContext
  static DropdownColorScheme dropdownColorsFromContext(BuildContext context) {
    return getDropdownColors(Theme.of(context).brightness);
  }
}

/// Color scheme class for form components
class FormColorScheme {
  final Color checkboxCheckedColor;
  final Color checkboxUncheckedColor;
  final Color checkboxDisabledColor;
  final Color checkboxBorderColor;
  final Color labelColor;
  final Color helperColor;
  final Color errorColor;
  final Color disabledColor;
  final Color borderColor;
  final Color focusColor;
  final Color errorBorderColor;
  final Color backgroundColor;
  final Color disabledBackgroundColor;

  const FormColorScheme({
    required this.checkboxCheckedColor,
    required this.checkboxUncheckedColor,
    required this.checkboxDisabledColor,
    required this.checkboxBorderColor,
    required this.labelColor,
    required this.helperColor,
    required this.errorColor,
    required this.disabledColor,
    required this.borderColor,
    required this.focusColor,
    required this.errorBorderColor,
    required this.backgroundColor,
    required this.disabledBackgroundColor,
  });
}

/// Color scheme class for alert dialog colors
class AlertColorScheme {
  final Color backgroundColor;
  final Color surfaceColor;
  final Color titleColor;
  final Color messageColor;
  final Color buttonTextColor;
  final Color secondaryButtonTextColor;
  final Color dividerColor;
  final Color borderColor;
  final Color primaryButtonColor;
  final Color primaryButtonHoverColor;
  final Color secondaryButtonColor;
  final Color secondaryButtonHoverColor;
  final Color loadingIndicatorColor;
  final Color closeIconColor;
  final Color shadowColor;

  const AlertColorScheme({
    required this.backgroundColor,
    required this.surfaceColor,
    required this.titleColor,
    required this.messageColor,
    required this.buttonTextColor,
    required this.secondaryButtonTextColor,
    required this.dividerColor,
    required this.borderColor,
    required this.primaryButtonColor,
    required this.primaryButtonHoverColor,
    required this.secondaryButtonColor,
    required this.secondaryButtonHoverColor,
    required this.loadingIndicatorColor,
    required this.closeIconColor,
    required this.shadowColor,
  });
}

/// Color scheme class for button components
class ButtonColorScheme {
  final Color primaryButtonColor;
  final Color primaryButtonHoverColor;
  final Color primaryButtonPressedColor;
  final Color primaryTextColor;
  final Color disabledButtonColor;
  final Color disabledTextColor;
  final Color loadingIndicatorColor;

  const ButtonColorScheme({
    required this.primaryButtonColor,
    required this.primaryButtonHoverColor,
    required this.primaryButtonPressedColor,
    required this.primaryTextColor,
    required this.disabledButtonColor,
    required this.disabledTextColor,
    required this.loadingIndicatorColor,
  });
}

/// Color scheme class for DateTextField component
class DateTextFieldColorScheme {
  final Color inputBackgroundColor;
  final Color inputBorderColor;
  final Color inputFocusedBorderColor;
  final Color inputSuccessBorderColor;
  final Color inputTextColor;
  final Color inputHintTextColor;
  final Color labelColor;
  final Color helperTextColor;
  final Color errorTextColor;
  final Color disabledBackgroundColor;
  final Color disabledBorderColor;
  final Color disabledTextColor;
  final Color iconColor;
  final Color disabledIconColor;
  final Color cursorColor;
  final Color selectionColor;

  const DateTextFieldColorScheme({
    required this.inputBackgroundColor,
    required this.inputBorderColor,
    required this.inputFocusedBorderColor,
    required this.inputSuccessBorderColor,
    required this.inputTextColor,
    required this.inputHintTextColor,
    required this.labelColor,
    required this.helperTextColor,
    required this.errorTextColor,
    required this.disabledBackgroundColor,
    required this.disabledBorderColor,
    required this.disabledTextColor,
    required this.iconColor,
    required this.disabledIconColor,
    required this.cursorColor,
    required this.selectionColor,
  });
}

/// Color scheme class for generic TextField component
class TextFieldColorScheme {
  final Color backgroundColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color successBorderColor;
  final Color textColor;
  final Color hintTextColor;
  final Color labelColor;
  final Color errorTextColor;
  final Color disabledBackgroundColor;
  final Color disabledBorderColor;
  final Color disabledTextColor;
  final Color cursorColor;
  final Color selectionColor;

  const TextFieldColorScheme({
    required this.backgroundColor,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.successBorderColor,
    required this.textColor,
    required this.hintTextColor,
    required this.labelColor,
    required this.errorTextColor,
    required this.disabledBackgroundColor,
    required this.disabledBorderColor,
    required this.disabledTextColor,
    required this.cursorColor,
    required this.selectionColor,
  });
}

/// Color scheme class for PhoneNumber input component
class PhoneFieldColorScheme {
  final Color backgroundColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color successBorderColor;
  final Color textColor;
  final Color hintTextColor;
  final Color labelColor;
  final Color errorTextColor;
  final Color disabledBackgroundColor;
  final Color disabledBorderColor;
  final Color disabledTextColor;
  final Color cursorColor;
  final Color selectionColor;
  final Color dropdownBackgroundColor;
  final Color dropdownBorderColor;
  final Color dropdownTextColor;
  final Color dropdownIconColor;
  final Color dropdownDisabledColor;

  const PhoneFieldColorScheme({
    required this.backgroundColor,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.successBorderColor,
    required this.textColor,
    required this.hintTextColor,
    required this.labelColor,
    required this.errorTextColor,
    required this.disabledBackgroundColor,
    required this.disabledBorderColor,
    required this.disabledTextColor,
    required this.cursorColor,
    required this.selectionColor,
    required this.dropdownBackgroundColor,
    required this.dropdownBorderColor,
    required this.dropdownTextColor,
    required this.dropdownIconColor,
    required this.dropdownDisabledColor,
  });
}

/// Color scheme class for OTP input component
class OTPFieldColorScheme {
  final Color backgroundColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color textColor;
  final Color cursorColor;
  final Color errorTextColor;
  final Color disabledBackgroundColor;
  final Color disabledBorderColor;
  final Color disabledTextColor;
  final Color selectionColor;

  const OTPFieldColorScheme({
    required this.backgroundColor,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.textColor,
    required this.cursorColor,
    required this.errorTextColor,
    required this.disabledBackgroundColor,
    required this.disabledBorderColor,
    required this.disabledTextColor,
    required this.selectionColor,
  });
}

/// Color scheme class for PAN input component
class PANFieldColorScheme {
  final Color backgroundColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color textColor;
  final Color cursorColor;
  final Color errorTextColor;
  final Color disabledBackgroundColor;
  final Color disabledBorderColor;
  final Color disabledTextColor;
  final Color selectionColor;

  const PANFieldColorScheme({
    required this.backgroundColor,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.textColor,
    required this.cursorColor,
    required this.errorTextColor,
    required this.disabledBackgroundColor,
    required this.disabledBorderColor,
    required this.disabledTextColor,
    required this.selectionColor,
  });
}

class AadhaarFieldColorScheme {
  final Color backgroundColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color textColor;
  final Color cursorColor;
  final Color errorTextColor;
  final Color disabledBackgroundColor;
  final Color disabledBorderColor;
  final Color disabledTextColor;
  final Color selectionColor;

  const AadhaarFieldColorScheme({
    required this.backgroundColor,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.textColor,
    required this.cursorColor,
    required this.errorTextColor,
    required this.disabledBackgroundColor,
    required this.disabledBorderColor,
    required this.disabledTextColor,
    required this.selectionColor,
  });
}

/// Color scheme class for Address input component
class AddressFieldColorScheme {
  final Color containerBackgroundColor;
  final Color containerBorderColor;
  final Color backgroundColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color textColor;
  final Color hintTextColor;
  final Color labelColor;
  final Color errorTextColor;
  final Color disabledBackgroundColor;
  final Color disabledBorderColor;
  final Color disabledTextColor;
  final Color cursorColor;
  final Color selectionColor;
  final Color addIconColor;
  final Color deleteIconColor;
  final Color disabledIconColor;
  final Color dropdownBackgroundColor;
  final Color dropdownBorderColor;
  final Color dropdownTextColor;
  final Color dropdownIconColor;

  const AddressFieldColorScheme({
    required this.containerBackgroundColor,
    required this.containerBorderColor,
    required this.backgroundColor,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.textColor,
    required this.hintTextColor,
    required this.labelColor,
    required this.errorTextColor,
    required this.disabledBackgroundColor,
    required this.disabledBorderColor,
    required this.disabledTextColor,
    required this.cursorColor,
    required this.selectionColor,
    required this.addIconColor,
    required this.deleteIconColor,
    required this.disabledIconColor,
    required this.dropdownBackgroundColor,
    required this.dropdownBorderColor,
    required this.dropdownTextColor,
    required this.dropdownIconColor,
  });
}

/// Color scheme class for Chip component
class ChipColorScheme {
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final Color removeIconColor;
  final Color disabledBackgroundColor;
  final Color disabledBorderColor;
  final Color disabledTextColor;
  final Color disabledRemoveIconColor;

  const ChipColorScheme({
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    required this.removeIconColor,
    required this.disabledBackgroundColor,
    required this.disabledBorderColor,
    required this.disabledTextColor,
    required this.disabledRemoveIconColor,
  });
}

/// Color scheme class for Radio Button component
class RadioButtonColorScheme {
  final Color activeColor;
  final Color inactiveColor;
  final Color disabledColor;
  final Color labelColor;
  final Color disabledLabelColor;
  final Color errorColor;

  const RadioButtonColorScheme({
    required this.activeColor,
    required this.inactiveColor,
    required this.disabledColor,
    required this.labelColor,
    required this.disabledLabelColor,
    required this.errorColor,
  });
}

/// Color scheme class for Dropdown component
class DropdownColorScheme {
  final Color backgroundColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color successBorderColor;
  final Color textColor;
  final Color hintTextColor;
  final Color labelColor;
  final Color errorTextColor;
  final Color disabledBackgroundColor;
  final Color disabledBorderColor;
  final Color disabledTextColor;
  final Color dropdownIconColor;
  final Color overlayBackgroundColor;
  final Color overlayBorderColor;
  final Color overlayItemHoverColor;
  final Color selectedItemColor;
  final Color selectedItemBackgroundColor;
  final Color searchBackgroundColor;
  final Color searchBorderColor;
  final Color checkboxColor;
  final Color shadowColor;

  const DropdownColorScheme({
    required this.backgroundColor,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.successBorderColor,
    required this.textColor,
    required this.hintTextColor,
    required this.labelColor,
    required this.errorTextColor,
    required this.disabledBackgroundColor,
    required this.disabledBorderColor,
    required this.disabledTextColor,
    required this.dropdownIconColor,
    required this.overlayBackgroundColor,
    required this.overlayBorderColor,
    required this.overlayItemHoverColor,
    required this.selectedItemColor,
    required this.selectedItemBackgroundColor,
    required this.searchBackgroundColor,
    required this.searchBorderColor,
    required this.checkboxColor,
    required this.shadowColor,
  });
}

/// Color scheme class for TabBar component
class TabBarColorScheme {
  final Color backgroundColor;
  final Color activeTabTextColor;
  final Color inactiveTabTextColor;
  final Color indicatorColor;
  final Color dividerColor;
  final Color disabledTabTextColor;

  const TabBarColorScheme({
    required this.backgroundColor,
    required this.activeTabTextColor,
    required this.inactiveTabTextColor,
    required this.indicatorColor,
    required this.dividerColor,
    required this.disabledTabTextColor,
  });
}

/// Color scheme class for Password field component
class PasswordFieldColorScheme {
  final Color backgroundColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color successBorderColor;
  final Color textColor;
  final Color hintTextColor;
  final Color labelColor;
  final Color errorTextColor;
  final Color disabledBackgroundColor;
  final Color disabledBorderColor;
  final Color disabledTextColor;
  final Color cursorColor;
  final Color toggleIconColor;
  final Color validationValidColor;
  final Color validationInvalidColor;
  final Color validationNeutralColor;

  const PasswordFieldColorScheme({
    required this.backgroundColor,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.successBorderColor,
    required this.textColor,
    required this.hintTextColor,
    required this.labelColor,
    required this.errorTextColor,
    required this.disabledBackgroundColor,
    required this.disabledBorderColor,
    required this.disabledTextColor,
    required this.cursorColor,
    required this.toggleIconColor,
    required this.validationValidColor,
    required this.validationInvalidColor,
    required this.validationNeutralColor,
  });
}
