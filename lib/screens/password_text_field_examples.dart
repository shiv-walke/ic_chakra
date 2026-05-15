import 'package:flutter/material.dart';
import '../widgets/custom_password_text_field.dart';

/// Example page demonstrating the CustomPasswordTextField component.
///
/// Shows various use cases:
/// - Basic password input with validation
/// - Copy/paste disabled
/// - Disabled state
/// - Real-time validation feedback
class PasswordTextFieldExamplesScreen extends StatefulWidget {
  const PasswordTextFieldExamplesScreen({super.key});

  @override
  State<PasswordTextFieldExamplesScreen> createState() =>
      _PasswordTextFieldExamplesScreenState();
}

class _PasswordTextFieldExamplesScreenState
    extends State<PasswordTextFieldExamplesScreen> {
  final TextEditingController _basicController = TextEditingController();
  final TextEditingController _noPasteController = TextEditingController();
  final TextEditingController _disabledController = TextEditingController();

  bool _basicIsValid = false;

  @override
  void dispose() {
    _basicController.dispose();
    _noPasteController.dispose();
    _disabledController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Password TextField Examples'),
        backgroundColor: const Color(0xFFE3530F),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Example 1: Basic Password Input
          _buildSection(
            title: '1. Basic Password Input',
            description:
                'Standard password field with show/hide toggle and validation',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomPasswordTextField(
                  controller: _basicController,
                  labelText: 'Password',
                  hintText: 'Enter your password',
                  onValidPassword: (isValid) {
                    setState(() {
                      _basicIsValid = isValid;
                    });
                  },
                ),
                const SizedBox(height: 16),
                _buildStatusDisplay(
                  'Validation Status',
                  _basicIsValid
                      ? 'Password is valid ✓'
                      : 'Password does not meet all requirements',
                  _basicIsValid,
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          // Example 2: No Copy/Paste
          _buildSection(
            title: '2. Copy/Paste Disabled',
            description: 'Password field with copy/paste operations disabled',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomPasswordTextField(
                  controller: _noPasteController,
                  labelText: 'Secure Password',
                  hintText: 'Type your password (no paste)',
                  allowCopyPaste: false,
                  onValidPassword: (_) {},
                ),
                const SizedBox(height: 16),
                _buildStatusDisplay(
                  'Security Note',
                  'Copy/paste operations are disabled',
                  true,
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          // Example 3: Disabled State
          _buildSection(
            title: '3. Disabled Password Field',
            description: 'Password field in read-only disabled state',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomPasswordTextField(
                  controller: _disabledController..text = 'SecurePass123!',
                  labelText: 'Current Password',
                  isDisabled: true,
                  onValidPassword: (_) {},
                ),
                const SizedBox(height: 16),
                _buildStatusDisplay(
                  'Field Status',
                  'This field is disabled and read-only',
                  true,
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          // Example 4: Validation Requirements Info
          _buildSection(
            title: '4. Password Requirements',
            description: 'All requirements that must be met',
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[300]!, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'A valid password must contain:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Mulish',
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildRequirementItem('✓ Minimum 8 characters'),
                  _buildRequirementItem('✓ At least 1 uppercase letter (A–Z)'),
                  _buildRequirementItem('✓ At least 1 lowercase letter (a–z)'),
                  _buildRequirementItem('✓ At least 1 numeric digit (0–9)'),
                  _buildRequirementItem(
                    '✓ At least 1 special character (! @ #  % ^ & * etc.)',
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 40),

          // Example 5: Password Examples
          _buildSection(
            title: '5. Valid Password Examples',
            description: 'Try these to see validation pass',
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green[300]!, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Example valid passwords:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Mulish',
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildPasswordExample('SecurePass123!'),
                  _buildPasswordExample('MyPassword@456'),
                  _buildPasswordExample('Correct#Horse1'),
                  _buildPasswordExample('Welcome2Flutter!'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String description,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: 'Mulish',
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
            fontFamily: 'Mulish',
          ),
        ),
        const SizedBox(height: 16),
        child,
      ],
    );
  }

  Widget _buildStatusDisplay(String title, String message, bool isSuccess) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSuccess ? Colors.green[50] : Colors.orange[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSuccess ? Colors.green : Colors.orange,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Mulish',
              fontSize: 14,
              color: isSuccess ? Colors.green[900] : Colors.orange[900],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            style: TextStyle(
              fontFamily: 'Mulish',
              fontSize: 12,
              color: isSuccess ? Colors.green[700] : Colors.orange[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequirementItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontFamily: 'Mulish', fontSize: 13),
      ),
    );
  }

  Widget _buildPasswordExample(String password) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        password,
        style: const TextStyle(
          fontFamily: 'Mulish',
          fontSize: 13,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
