import 'package:flutter/material.dart';

/// Centralized text styling for the application
/// All styles use Mulish font family and follow the design system
class AppTextStyles {
  // Private constructor to prevent instantiation
  AppTextStyles._();

  // ==================== Heading Styles ====================

  // ==================== Body Styles ====================

  /// Large body text (16sp, regular, Mulish)
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    letterSpacing: 0.5,
  );

  /// Medium body text (14sp, regular, Mulish)
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.57,
    letterSpacing: 0.25,
  );

  /// Small body text (12sp, regular, Mulish)
  static const TextStyle bodySmall = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.67,
    letterSpacing: 0.4,
  );

  // ==================== Label Styles ====================

  /// Large label (14sp, medium, Mulish)
  static const TextStyle labelLarge = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.43,
    letterSpacing: 0.1,
  );

  /// Medium label (12sp, medium, Mulish)
  static const TextStyle labelMedium = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    letterSpacing: 0.5,
  );

  /// Small label (11sp, semibold, Mulish)
  static const TextStyle labelSmall = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.45,
    letterSpacing: 0.5,
  );

  // ==================== Form Styles ====================

  /// Form group label (14sp, semibold, Mulish)
  static const TextStyle formLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0,
  );

  /// Form helper text (12sp, regular, Mulish)
  static const TextStyle formHelper = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.67,
    letterSpacing: 0.4,
  );

  /// Form error text (12sp, medium, Mulish)
  static const TextStyle formError = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    letterSpacing: 0.4,
  );

  /// Checkbox label (14sp, regular, Mulish)
  static const TextStyle checkboxLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  // ==================== Radio Button Text Styles ====================

  /// Radio group label (14sp, semibold, Mulish)
  static const TextStyle radioGroupLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0,
  );

  /// Radio option label (14sp, regular, Mulish)
  static const TextStyle radioLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  /// Radio error text (12sp, medium, Mulish)
  static const TextStyle radioError = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    letterSpacing: 0.4,
  );

  // ==================== Button Styles ====================

  /// Button text (14sp, semibold, Mulish)
  static const TextStyle buttonText = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );

  /// Small button text (12sp, semibold, Mulish)
  static const TextStyle buttonSmall = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.67,
    letterSpacing: 0.5,
  );

  // ==================== Caption Styles ====================

  /// Caption text (12sp, regular, Mulish)
  static const TextStyle caption = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.67,
    letterSpacing: 0,
  );

  /// Overline text (11sp, semibold, Mulish)
  static const TextStyle overline = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.45,
    letterSpacing: 1.5,
  );

  // ==================== DateTextField Styles ====================

  /// DateTextField input text (14sp, regular, Mulish)
  static const TextStyle dateTextFieldInput = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  /// DateTextField label (14sp, semibold, Mulish)
  static const TextStyle dateTextFieldLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0,
  );

  /// DateTextField hint text (14sp, regular, Mulish)
  static const TextStyle dateTextFieldHint = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  // ==================== Generic TextField Styles ====================

  /// TextField input text (14sp, regular, Mulish)
  static const TextStyle textFieldInput = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  /// TextField label (14sp, semibold, Mulish)
  static const TextStyle textFieldLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0,
  );

  /// TextField hint text (14sp, regular, Mulish)
  static const TextStyle textFieldHint = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  /// TextField error text (12sp, medium, Mulish)
  static const TextStyle textFieldError = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    letterSpacing: 0.4,
  );

  // ==================== PhoneNumber Field Styles ====================

  /// Phone field input text (14sp, regular, Mulish)
  static const TextStyle phoneFieldInput = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  /// Phone field label (14sp, semibold, Mulish)
  static const TextStyle phoneFieldLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0,
  );

  /// Phone field hint text (14sp, regular, Mulish)
  static const TextStyle phoneFieldHint = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  /// Phone field error text (12sp, medium, Mulish)
  static const TextStyle phoneFieldError = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    letterSpacing: 0.4,
  );

  // ==================== OTP Field Styles ====================

  /// OTP field input text (20sp, semibold, Mulish) - larger for visibility
  static const TextStyle otpInput = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.5,
  );

  /// OTP field label (14sp, semibold, Mulish)
  static const TextStyle otpLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0,
  );

  /// OTP field error text (12sp, medium, Mulish)
  static const TextStyle otpError = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    letterSpacing: 0.4,
  );

  // ==================== PAN Field Styles ====================

  /// PAN field input text (16sp, semibold, Mulish)
  static const TextStyle panInput = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.25,
    letterSpacing: 0.5,
  );

  /// PAN field label (14sp, semibold, Mulish)
  static const TextStyle panLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0,
  );

  /// PAN field error text (12sp, medium, Mulish)
  static const TextStyle panError = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    letterSpacing: 0.4,
  );

  // ==================== Aadhaar Field Text Styles ====================

  static const TextStyle aadhaarInput = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    fontFamily: 'Mulish',
  );

  static const TextStyle aadhaarLabel = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    fontFamily: 'Mulish',
  );

  static const TextStyle aadhaarError = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    fontFamily: 'Mulish',
  );

  // ==================== Address Field Text Styles ====================

  /// Address field input text (16sp, medium, Mulish)
  static const TextStyle addressInput = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0.15,
  );

  /// Address field label (14sp, semibold, Mulish)
  static const TextStyle addressLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );

  /// Address field error text (12sp, medium, Mulish)
  static const TextStyle addressError = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    letterSpacing: 0.4,
  );

  /// Address type dropdown text (16sp, medium, Mulish)
  static const TextStyle addressDropdown = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0.15,
  );

  /// Address field hint text (14sp, regular, Mulish)
  static const TextStyle addressHint = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  // ==================== Chip Text Styles ====================

  /// Chip label text (14sp, semibold, Mulish)
  static const TextStyle chipLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );

  // ==================== Tab Bar Text Styles ====================

  /// Tab bar text - active and inactive (14sp, semibold, Mulish)
  static const TextStyle tabText = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );

  /// Tab bar text - disabled (14sp, semibold, Mulish with reduced opacity)
  static const TextStyle tabTextDisabled = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );

  // ==================== Password Field Text Styles ====================

  /// Password field input text (16sp, medium, Mulish)
  static const TextStyle passwordInput = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0.15,
  );

  /// Password field label (14sp, semibold, Mulish)
  static const TextStyle passwordLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );

  /// Password validation text (12sp, medium, Mulish)
  static const TextStyle passwordValidation = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    letterSpacing: 0.4,
  );

  /// Password field hint text (14sp, regular, Mulish)
  static const TextStyle passwordHint = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  // ==================== Dropdown Styles ====================

  /// Dropdown label text (14sp, semibold, Mulish)
  static const TextStyle dropdownLabel = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );

  /// Dropdown selected value text (14sp, medium, Mulish)
  static const TextStyle dropdownValue = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.43,
    letterSpacing: 0.25,
  );

  /// Dropdown hint text (14sp, regular, Mulish)
  static const TextStyle dropdownHint = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  /// Dropdown item text (14sp, regular, Mulish)
  static const TextStyle dropdownItem = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  /// Dropdown selected item text (14sp, semibold, Mulish)
  static const TextStyle dropdownItemSelected = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.25,
  );

  /// Dropdown error text (12sp, medium, Mulish)
  static const TextStyle dropdownError = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    letterSpacing: 0.4,
  );

  /// Dropdown search field text (14sp, regular, Mulish)
  static const TextStyle dropdownSearch = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );

  /// Dropdown chip text (12sp, medium, Mulish)
  static const TextStyle dropdownChip = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    letterSpacing: 0.4,
  );
}
