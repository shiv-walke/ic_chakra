import 'package:flutter/material.dart';
import '../widgets/custom_otp_input.dart';

/// Example screen demonstrating CustomOTPInput usage scenarios
class OTPExamplesScreen extends StatefulWidget {
  const OTPExamplesScreen({super.key});

  @override
  State<OTPExamplesScreen> createState() => _OTPExamplesScreenState();
}

class _OTPExamplesScreenState extends State<OTPExamplesScreen> {
  String _basicOTP = '';
  String _customLengthOTP = '';
  String _noPasteOTP = '';
  String _customErrorOTP = '';

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(title: const Text('OTP Input Examples')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 12.0 : 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: isMobile ? 16 : 24),
            _buildExampleSection(
              title: '1. Basic OTP (6 digits)',
              description: 'Standard OTP input with auto-focus',
              child: CustomOTPInput(
                labelText: 'Enter OTP',
                onChanged: (value) {
                  setState(() => _basicOTP = value);
                  debugPrint('OTP changed: $value');
                },
                onCompleted: (value) {
                  debugPrint('OTP completed: $value');
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('OTP Verified: $value')),
                  );
                },
              ),
              value: _basicOTP,
            ),

            _buildExampleSection(
              title: '2. Custom Length (4 digits)',
              description: 'Shortened OTP for quick verification',
              child: CustomOTPInput(
                length: 4,
                labelText: 'Quick OTP',
                onChanged: (value) {
                  setState(() => _customLengthOTP = value);
                  debugPrint('4-digit OTP: $value');
                },
              ),
              value: _customLengthOTP,
            ),

            _buildExampleSection(
              title: '3. No Copy/Paste',
              description: 'Secure OTP input with paste disabled',
              child: CustomOTPInput(
                labelText: 'Secure OTP',
                allowCopyPaste: false,
                onChanged: (value) {
                  setState(() => _noPasteOTP = value);
                  debugPrint('Secure OTP: $value');
                },
              ),
              value: _noPasteOTP,
            ),

            _buildExampleSection(
              title: '4. Custom Error Message',
              description: 'Shows custom validation text',
              child: CustomOTPInput(
                labelText: 'OTP with Custom Error',
                errorText: 'Please enter all 6 digits from SMS',
                onChanged: (value) {
                  setState(() => _customErrorOTP = value);
                },
              ),
              value: _customErrorOTP,
            ),

            _buildExampleSection(
              title: '5. Disabled State',
              description: 'Read-only OTP field',
              child: CustomOTPInput(
                labelText: 'Disabled OTP',
                isDisabled: true,
              ),
              value: 'Disabled (no input)',
            ),

            SizedBox(height: isMobile ? 24 : 32),
            _buildInfoPanel(isMobile),
            SizedBox(height: isMobile ? 24 : 32),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleSection({
    required String title,
    required String description,
    required Widget child,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 12),
          child,
          const SizedBox(height: 8),
          Text('Current: $value', style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _buildInfoPanel(bool isMobile) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue[50],
        border: Border.all(color: Colors.blue[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.all(isMobile ? 12.0 : 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'OTP Input Rules',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildRuleItem('✓ Digits:', 'One digit per field (0-9)'),
          _buildRuleItem('✓ Auto-focus:', 'Moves to next on digit entry'),
          _buildRuleItem(
            '✓ Backspace:',
            'Clears field, moves to previous if empty',
          ),
          _buildRuleItem('✓ Paste:', 'Distributes across fields (if enabled)'),
          _buildRuleItem('✓ Length:', 'Configurable (default 6)'),
          const SizedBox(height: 8),
          _buildRuleItem('✗ Rejects:', 'Letters, spaces, special chars'),
          _buildRuleItem('✗ Rejects:', 'Multiple digits per field'),
        ],
      ),
    );
  }

  Widget _buildRuleItem(String label, String rule) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.green,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(rule, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
