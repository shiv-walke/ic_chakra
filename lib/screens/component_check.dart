import 'package:flutter/material.dart';
import '../widgets/custom_alert_dialog.dart';
import 'radio_button_group_examples.dart';
import 'dropdown_examples.dart';
import 'new_components_examples.dart';
// Quick link to New Components examples

/// Test screen for CustomAlertDialog widget
/// Demonstrates all variations and use cases
class ComponentCheck extends StatefulWidget {
  const ComponentCheck({super.key});

  @override
  State<ComponentCheck> createState() => _ComponentCheckState();
}

class _ComponentCheckState extends State<ComponentCheck> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CustomAlertDialog Test'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Quick link to Radio Button Group examples
          _buildTestButton(
            'Open Radio Button Group Examples',
            () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const RadioButtonGroupExamplesScreen(),
              ),
            ),
          ),
          const Divider(height: 32),
          // Quick link to Dropdown examples
          _buildTestButton(
            'Open Dropdown Examples',
            () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const DropdownExamplesScreen()),
            ),
          ),
          const Divider(height: 32),
          const Text(
            'Alert Dialog Examples',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Example 1: Simple Alert
          _buildTestButton('Simple Alert', () => _showSimpleAlert()),

          // Example 2: Alert with Icon
          _buildTestButton('Alert with Icon', () => _showAlertWithIcon()),

          // Example 3: Confirmation with Secondary Button
          _buildTestButton(
            'Confirmation Dialog',
            () => _showConfirmationDialog(),
          ),

          // Example 4: Warning Dialog
          _buildTestButton('Warning Dialog', () => _showWarningDialog()),

          // Example 5: Success Dialog
          _buildTestButton('Success Dialog', () => _showSuccessDialog()),

          // Example 6: Error Dialog
          _buildTestButton('Error Dialog', () => _showErrorDialog()),

          // Example 7: Loading Dialog
          _buildTestButton('Loading Dialog', () => _showLoadingDialog()),

          // Example 8: Dialog with Close Icon
          _buildTestButton(
            'Dialog with Close Icon',
            () => _showDialogWithCloseIcon(),
          ),
          _buildTestButton(
            'Open New Components Examples',
            () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const NewComponentsExamplesScreen(),
              ),
            ),
          ),
          const Divider(height: 32),
          // Example 9: Long Content Dialog
          _buildTestButton(
            'Long Content Dialog',
            () => _showLongContentDialog(),
          ),

          // Example 10: Non-Dismissible Dialog
          _buildTestButton(
            'Non-Dismissible Dialog',
            () => _showNonDismissibleDialog(),
          ),
        ],
      ),
    );
  }

  Widget _buildTestButton(String label, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(label),
      ),
    );
  }

  /// Example 1: Simple alert with just message
  void _showSimpleAlert() {
    showDialog(
      context: context,
      builder: (ctx) => CustomAlertDialog(
        message: 'This is a simple alert message without title or icon.',
        primaryButtonText: 'OK',
        onPrimaryPressed: () => Navigator.of(ctx).pop(),
      ),
    );
  }

  /// Example 2: Alert with icon and title
  void _showAlertWithIcon() {
    showDialog(
      context: context,
      builder: (ctx) => CustomAlertDialog(
        icon: Icons.info_outline,
        title: 'Information',
        message:
            'This dialog demonstrates the use of custom icons for better visual communication.',
        primaryButtonText: 'Got it',
        onPrimaryPressed: () => Navigator.of(ctx).pop(),
      ),
    );
  }

  /// Example 3: Confirmation with secondary button
  void _showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (ctx) => CustomAlertDialog(
        title: 'Save Changes?',
        message: 'Do you want to save your changes before leaving this page?',
        primaryButtonText: 'Save',
        onPrimaryPressed: () {
          ScaffoldMessenger.of(ctx).showSnackBar(
            const SnackBar(content: Text('Changes saved successfully!')),
          );
          Navigator.of(ctx).pop();
        },
        secondaryButtonText: 'Discard',
        onSecondaryPressed: () => Navigator.of(ctx).pop(),
      ),
    );
  }

  /// Example 4: Warning dialog
  void _showWarningDialog() {
    showDialog(
      context: context,
      builder: (ctx) => CustomAlertDialog(
        icon: Icons.warning_rounded,
        iconColor: Colors.orange,
        iconBackgroundColor: Colors.orange.withOpacity(0.1),
        title: 'Warning',
        message:
            'Are you sure you want to delete this item? This action cannot be undone.',
        primaryButtonText: 'Delete',
        onPrimaryPressed: () {
          ScaffoldMessenger.of(
            ctx,
          ).showSnackBar(const SnackBar(content: Text('Item deleted!')));
          Navigator.of(ctx).pop();
        },
        secondaryButtonText: 'Cancel',
        onSecondaryPressed: () => Navigator.of(ctx).pop(),
      ),
    );
  }

  /// Example 5: Success dialog
  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (ctx) => CustomAlertDialog(
        icon: Icons.check_circle,
        iconColor: Colors.green,
        iconBackgroundColor: Colors.green.withOpacity(0.1),
        title: 'Success',
        message: 'Your operation has been completed successfully!',
        primaryButtonText: 'Continue',
        onPrimaryPressed: () => Navigator.of(ctx).pop(),
      ),
    );
  }

  /// Example 6: Error dialog
  void _showErrorDialog() {
    showDialog(
      context: context,
      builder: (ctx) => CustomAlertDialog(
        icon: Icons.error_outline,
        iconColor: Colors.red,
        iconBackgroundColor: Colors.red.withOpacity(0.1),
        title: 'Error',
        message:
            'Something went wrong. Please try again or contact support if the problem persists.',
        primaryButtonText: 'OK',
        onPrimaryPressed: () => Navigator.of(ctx).pop(),
      ),
    );
  }

  /// Example 7: Loading dialog (simulated async operation)
  void _showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => CustomAlertDialog(
        icon: Icons.hourglass_empty,
        iconColor: Colors.purple,
        iconBackgroundColor: Colors.purple.withOpacity(0.1),
        title: 'Processing',
        message: 'Please wait while we process your request...',
        primaryButtonText: 'Done',
        onPrimaryPressed: () {
          _simulateAsyncOperation(ctx);
        },
        isLoading: _isLoading,
        isDismissible: false,
      ),
    );
  }

  Future<void> _simulateAsyncOperation(BuildContext ctx) async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 3));
    setState(() => _isLoading = false);
    if (mounted && ctx.mounted) {
      Navigator.of(ctx).pop();
      ScaffoldMessenger.of(
        ctx,
      ).showSnackBar(const SnackBar(content: Text('Operation completed!')));
    }
  }

  /// Example 8: Dialog with close icon
  void _showDialogWithCloseIcon() {
    showDialog(
      context: context,
      builder: (ctx) => CustomAlertDialog(
        icon: Icons.notifications,
        iconColor: Colors.teal,
        iconBackgroundColor: Colors.teal.withOpacity(0.1),
        title: 'Notification',
        message:
            'This dialog has a close icon in the top-right corner for easy dismissal.',
        primaryButtonText: 'OK',
        onPrimaryPressed: () => Navigator.of(ctx).pop(),
        showCloseIcon: true,
      ),
    );
  }

  /// Example 9: Dialog with long content (demonstrates scrolling)
  void _showLongContentDialog() {
    const longText = '''
Flutter CustomAlertDialog Widget

This is a demonstration of a dialog with long content. The dialog supports automatic scrolling for messages that exceed the available vertical space.

Key Features:
• Responsive design that adapts to mobile and tablet screens
• Smooth scrolling for long content
• Full dark mode support with theme awareness
• Complete accessibility features (Semantics, text scaling)
• Touch-friendly button sizes and ripple effects
• Support for custom icons and widgets
• Customizable title, message, and action buttons
• Optional close icon button
• Loading state support for async operations
• Non-dismissible mode for critical actions

Color Management:
All colors are centralized in AppColors for easy customization across the entire application. The widget automatically adapts to light and dark themes using the device theme preference.

Animation:
Dialogs appear with smooth fade and scale animations for a polished user experience.

You can include as much text as needed here, and it will scroll automatically when it exceeds the maximum available height. This is useful for displaying detailed information, terms and conditions, or any other lengthy content.
    ''';

    showDialog(
      context: context,
      builder: (ctx) => CustomAlertDialog(
        icon: Icons.description,
        iconColor: Colors.indigo,
        iconBackgroundColor: Colors.indigo.withOpacity(0.1),
        title: 'Long Content Example',
        message: longText,
        primaryButtonText: 'Close',
        onPrimaryPressed: () => Navigator.of(ctx).pop(),
        showCloseIcon: true,
      ),
    );
  }

  /// Example 10: Non-dismissible dialog
  void _showNonDismissibleDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => CustomAlertDialog(
        icon: Icons.lock_outline,
        iconColor: Colors.red,
        iconBackgroundColor: Colors.red.withOpacity(0.1),
        title: 'Required Action',
        message:
            'You must complete this action. The dialog cannot be dismissed by tapping outside or pressing the back button.',
        primaryButtonText: 'Accept',
        onPrimaryPressed: () => Navigator.of(ctx).pop(),
        secondaryButtonText: 'Learn More',
        onSecondaryPressed: () {
          Navigator.of(ctx).pop();
          ScaffoldMessenger.of(
            ctx,
          ).showSnackBar(const SnackBar(content: Text('Learn More pressed')));
        },
        isDismissible: false,
      ),
    );
  }
}
