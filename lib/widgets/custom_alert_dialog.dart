import 'package:flutter/material.dart';
import '../config/colors.dart';

/// A reusable, fully customizable AlertDialog widget
///
/// Provides a flexible dialog with support for:
/// - Custom title, message, and icon
/// - Primary and secondary actions
/// - Loading state
/// - Close icon
/// - Full light/dark mode support
/// - Responsive and accessible design
/// - Smooth animations
///
/// Does not handle navigation - parent must manage dialog dismissal.
class CustomAlertDialog extends StatelessWidget {
  /// Dialog title (optional)
  final String? title;

  /// Dialog message (required)
  final String message;

  /// Icon to display above title (optional) - only icon name/data, styling is handled internally
  final IconData? icon;

  /// Icon background color (optional) - if null, uses ICICI blue with opacity
  final Color? iconBackgroundColor;

  /// Icon color (optional) - if null, uses ICICI blue
  final Color? iconColor;

  /// Text for primary action button
  final String primaryButtonText;

  /// Callback for primary button press
  final VoidCallback onPrimaryPressed;

  /// Text for secondary action button (optional)
  final String? secondaryButtonText;

  /// Callback for secondary button press (optional)
  final VoidCallback? onSecondaryPressed;

  /// Whether dialog can be dismissed by tapping outside or back button
  final bool isDismissible;

  /// Whether to show close icon in top-right corner
  final bool showCloseIcon;

  /// Whether to show loading indicator
  final bool isLoading;

  const CustomAlertDialog({
    super.key,
    this.title,
    required this.message,
    this.icon,
    this.iconBackgroundColor,
    this.iconColor,
    required this.primaryButtonText,
    required this.onPrimaryPressed,
    this.secondaryButtonText,
    this.onSecondaryPressed,
    this.isDismissible = true,
    this.showCloseIcon = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.fromContext(context);
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;

    // Responsive breakpoints
    final isPhone = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1200;
    final isDesktop = screenWidth >= 1200;

    // Calculate responsive dimensions
    final dialogWidth = isPhone
        ? screenWidth * 0.9
        : isTablet
        ? screenWidth * 0.6
        : screenWidth * 0.45;

    final maxDialogWidth = isPhone
        ? 400
        : isTablet
        ? 500
        : 600;
    final finalDialogWidth = dialogWidth > maxDialogWidth
        ? maxDialogWidth
        : dialogWidth;

    final dialogHeight = screenHeight * 0.8;
    final insetPadding = isPhone
        ? 12.0
        : isTablet
        ? 20.0
        : 24.0;

    return PopScope(
      canPop: isDismissible,
      child: Dialog(
        backgroundColor: colors.backgroundColor,
        elevation: 8,
        insetPadding: EdgeInsets.all(insetPadding),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(isPhone ? 8 : 12),
        ),
        child: Container(
          constraints: BoxConstraints(
            maxWidth: finalDialogWidth.toDouble(),
            maxHeight: dialogHeight,
            minWidth: isPhone ? 280 : 300,
          ),
          decoration: BoxDecoration(
            color: colors.backgroundColor,
            borderRadius: BorderRadius.circular(isPhone ? 8 : 12),
            border: Border.all(color: colors.borderColor, width: 0.5),
          ),
          child: _buildDialogContent(
            context,
            colors,
            isPhone,
            isTablet,
            isDesktop,
          ),
        ),
      ),
    );
  }

  /// Builds the main dialog content with header, message, and actions
  Widget _buildDialogContent(
    BuildContext context,
    AlertColorScheme colors,
    bool isPhone,
    bool isTablet,
    bool isDesktop,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Header with optional close icon
        _buildHeader(context, colors, isPhone, isTablet, isDesktop),

        // Scrollable content area
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isPhone
                  ? 12
                  : isTablet
                  ? 18
                  : 24,
              vertical: isPhone
                  ? 10
                  : isTablet
                  ? 12
                  : 16,
            ),
            child: _buildContentArea(context, colors),
          ),
        ),

        // Action buttons
        _buildActionButtons(context, colors, isPhone, isTablet, isDesktop),
      ],
    );
  }

  /// Builds header with optional close icon
  Widget _buildHeader(
    BuildContext context,
    AlertColorScheme colors,
    bool isPhone,
    bool isTablet,
    bool isDesktop,
  ) {
    final iconContainerSize = isPhone
        ? 40.0
        : isTablet
        ? 44.0
        : 48.0;
    final iconSize = isPhone
        ? 24.0
        : isTablet
        ? 28.0
        : 32.0;
    final titleFontSize = isPhone
        ? 16.0
        : isTablet
        ? 18.0
        : 20.0;

    // Use provided colors or fallback to ICICI theme colors
    final Color finalIconColor = iconColor ?? colors.primaryButtonColor;
    final Color finalIconBgColor =
        iconBackgroundColor ?? colors.primaryButtonColor.withOpacity(0.1);

    return Container(
      padding: EdgeInsets.fromLTRB(
        isPhone
            ? 12
            : isTablet
            ? 18
            : 24,
        isPhone
            ? 12
            : isTablet
            ? 16
            : 20,
        isPhone
            ? 12
            : isTablet
            ? 18
            : 24,
        isPhone
            ? 10
            : isTablet
            ? 12
            : 16,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: colors.dividerColor, width: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon and Title together
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon if provided
              if (icon != null) ...[
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    height: iconContainerSize,
                    width: iconContainerSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: finalIconBgColor,
                    ),
                    alignment: Alignment.center,
                    child: Icon(icon!, color: finalIconColor, size: iconSize),
                  ),
                ),
                SizedBox(
                  height: isPhone
                      ? 8
                      : isTablet
                      ? 10
                      : 12,
                ),
              ],

              // Title if provided
              if (title != null)
                Semantics(
                  button: false,
                  enabled: true,
                  child: Text(
                    title!,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: colors.titleColor,
                      fontWeight: FontWeight.w600,
                      fontSize: titleFontSize,
                    ),
                    textScaleFactor: MediaQuery.of(context).textScaleFactor,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),

          // Spacer to push close icon to the right
          const Spacer(),

          // Close icon button
          if (showCloseIcon)
            SizedBox(
              width: isPhone ? 36 : 40,
              height: isPhone ? 36 : 40,
              child: Semantics(
                button: true,
                enabled: true,
                label: 'Close',
                child: IconButton(
                  icon: Icon(
                    Icons.close,
                    color: colors.closeIconColor,
                    size: isPhone ? 20 : 24,
                  ),
                  onPressed: isDismissible
                      ? () => Navigator.of(context).pop()
                      : null,
                  tooltip: 'Close',
                  splashRadius: isPhone ? 16 : 20,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Builds the content area with message and optional loading indicator
  Widget _buildContentArea(BuildContext context, AlertColorScheme colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Message
        Semantics(
          enabled: true,
          label: 'Message',
          child: Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colors.messageColor,
              height: 1.5,
            ),
            textScaleFactor: MediaQuery.of(context).textScaleFactor,
          ),
        ),

        // Loading indicator if isLoading is true
        if (isLoading) ...[
          SizedBox(height: 20),
          Center(
            child: SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(
                  colors.loadingIndicatorColor,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  /// Builds the action buttons row
  Widget _buildActionButtons(
    BuildContext context,
    AlertColorScheme colors,
    bool isPhone,
    bool isTablet,
    bool isDesktop,
  ) {
    final hasSecondary = secondaryButtonText != null;
    final buttonSpacing = isPhone
        ? 8.0
        : isTablet
        ? 10.0
        : 12.0;

    return Container(
      padding: EdgeInsets.fromLTRB(
        isPhone
            ? 10
            : isTablet
            ? 14
            : 16,
        isPhone
            ? 10
            : isTablet
            ? 12
            : 16,
        isPhone
            ? 10
            : isTablet
            ? 14
            : 16,
        isPhone
            ? 10
            : isTablet
            ? 12
            : 16,
      ),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.dividerColor, width: 0.5)),
      ),
      child: hasSecondary
          ? Row(
              children: [
                // Secondary button
                Expanded(
                  child: _buildSecondaryButton(context, colors, isPhone),
                ),
                SizedBox(width: buttonSpacing),

                // Primary button
                Expanded(child: _buildPrimaryButton(context, colors, isPhone)),
              ],
            )
          : _buildPrimaryButton(context, colors, isPhone),
    );
  }

  /// Builds the primary action button
  Widget _buildPrimaryButton(
    BuildContext context,
    AlertColorScheme colors,
    bool isPhone,
  ) {
    final fontSize = isPhone ? 14.0 : 15.0;

    return Semantics(
      button: true,
      enabled: !isLoading,
      label: primaryButtonText,
      onTap: isLoading ? null : onPrimaryPressed,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPrimaryPressed,
          borderRadius: BorderRadius.circular(8),
          splashColor: colors.primaryButtonHoverColor.withOpacity(0.2),
          highlightColor: colors.primaryButtonHoverColor.withOpacity(0.1),
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: isPhone ? 10 : 12,
              horizontal: isPhone ? 12 : 16,
            ),
            decoration: BoxDecoration(
              color: isLoading
                  ? colors.primaryButtonColor.withOpacity(0.6)
                  : colors.primaryButtonColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLoading)
                  SizedBox(
                    height: 14,
                    width: 14,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          colors.buttonTextColor,
                        ),
                      ),
                    ),
                  ),
                Expanded(
                  child: Text(
                    primaryButtonText,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: colors.buttonTextColor,
                      fontWeight: FontWeight.w600,
                      fontSize: fontSize,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textScaleFactor: MediaQuery.of(context).textScaleFactor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Builds the secondary action button
  Widget _buildSecondaryButton(
    BuildContext context,
    AlertColorScheme colors,
    bool isPhone,
  ) {
    final fontSize = isPhone ? 14.0 : 15.0;

    return Semantics(
      button: true,
      enabled: !isLoading,
      label: secondaryButtonText,
      onTap: (isLoading || onSecondaryPressed == null)
          ? null
          : onSecondaryPressed,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: (isLoading || onSecondaryPressed == null)
              ? null
              : onSecondaryPressed,
          borderRadius: BorderRadius.circular(8),
          splashColor: colors.secondaryButtonHoverColor.withOpacity(0.2),
          highlightColor: colors.secondaryButtonHoverColor.withOpacity(0.1),
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: isPhone ? 10 : 12,
              horizontal: isPhone ? 12 : 16,
            ),
            decoration: BoxDecoration(
              color: colors.secondaryButtonColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: colors.dividerColor, width: 0.5),
            ),
            child: Text(
              secondaryButtonText!,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: colors.secondaryButtonTextColor,
                fontWeight: FontWeight.w600,
                fontSize: fontSize,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textScaleFactor: MediaQuery.of(context).textScaleFactor,
            ),
          ),
        ),
      ),
    );
  }
}

/// Extension on BuildContext for easy dialog access
extension CustomAlertDialogHelper on BuildContext {
  /// Show a custom alert dialog with fade and scale animation
  Future<void> showCustomAlertDialog({
    String? title,
    required String message,
    IconData? icon,
    Color? iconColor,
    Color? iconBackgroundColor,
    required String primaryButtonText,
    required VoidCallback onPrimaryPressed,
    String? secondaryButtonText,
    VoidCallback? onSecondaryPressed,
    bool isDismissible = true,
    bool showCloseIcon = false,
    bool isLoading = false,
  }) {
    return showGeneralDialog(
      context: this,
      barrierColor: Colors.black.withOpacity(0.4),
      barrierDismissible: isDismissible,
      barrierLabel: 'Alert Dialog',
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (ctx, anim1, anim2) {
        return CustomAlertDialog(
          title: title,
          message: message,
          icon: icon,
          iconColor: iconColor,
          iconBackgroundColor: iconBackgroundColor,
          primaryButtonText: primaryButtonText,
          onPrimaryPressed: onPrimaryPressed,
          secondaryButtonText: secondaryButtonText,
          onSecondaryPressed: onSecondaryPressed,
          isDismissible: isDismissible,
          showCloseIcon: showCloseIcon,
          isLoading: isLoading,
        );
      },
      transitionBuilder: (ctx, anim1, anim2, child) {
        return ScaleTransition(
          scale: Tween<double>(
            begin: 0.8,
            end: 1.0,
          ).animate(CurvedAnimation(parent: anim1, curve: Curves.easeOutCubic)),
          child: FadeTransition(
            opacity: Tween<double>(
              begin: 0.0,
              end: 1.0,
            ).animate(CurvedAnimation(parent: anim1, curve: Curves.easeOut)),
            child: child,
          ),
        );
      },
    );
  }
}
