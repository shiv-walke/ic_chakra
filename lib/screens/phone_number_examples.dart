import 'package:flutter/material.dart';
import '../widgets/custom_phone_number_field.dart';

/// Example screen demonstrating CustomPhoneNumberField usage scenarios
class PhoneNumberExamplesScreen extends StatefulWidget {
  const PhoneNumberExamplesScreen({super.key});

  @override
  State<PhoneNumberExamplesScreen> createState() =>
      _PhoneNumberExamplesScreenState();
}

class _PhoneNumberExamplesScreenState extends State<PhoneNumberExamplesScreen> {
  String _basicValue = '';
  String _usValue = '';
  String _customListValue = '';
  String _noPasteValue = '';
  String _prefilledValue = '';

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(title: const Text('Phone Number Examples')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 12.0 : 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: isMobile ? 16 : 24),
            _buildExampleSection(
              title: '1. Basic (default +91)',
              description: 'Standard segmented phone input with +91 default',
              child: CustomPhoneNumberField(
                allowCopyPaste: false,
                labelText: 'Phone Number',
                onChanged: (value) {
                  setState(() => _basicValue = value);
                  debugPrint('Basic phone: $value');
                },
              ),
              value: _basicValue,
            ),

            _buildExampleSection(
              title: '2. US Default Code',
              description: 'Country code starts at +1 and can switch',
              child: CustomPhoneNumberField(
                labelText: 'US Phone',
                countryCode: '+1',
                allowCopyPaste: false,
                countryCodeList: const ['+1', '+91', '+44'],
                onChanged: (value) {
                  setState(() => _usValue = value);
                  debugPrint('US phone: $value');
                },
              ),
              value: _usValue,
            ),

            _buildExampleSection(
              title: '3. Custom Country List',
              description: 'Includes +61 and +49; still validates 10 digits',
              child: CustomPhoneNumberField(
                labelText: 'Custom Codes',
                countryCode: '+61',
                countryCodeList: const ['+61', '+49', '+91'],
                onChanged: (value) {
                  setState(() => _customListValue = value);
                  debugPrint('Custom list phone: $value');
                },
              ),
              value: _customListValue,
            ),

            _buildExampleSection(
              title: '4. No Copy/Paste Allowed',
              description: 'Blocks paste and selection toolbar for security',
              child: CustomPhoneNumberField(
                labelText: 'Secure Phone',
                allowCopyPaste: false,
                onChanged: (value) {
                  setState(() => _noPasteValue = value);
                  debugPrint('No paste phone: $value');
                },
              ),
              value: _noPasteValue,
            ),

            _buildExampleSection(
              title: '5. Prefilled and Custom Error',
              description: 'Shows custom error message until filled',
              child: CustomPhoneNumberField(
                labelText: 'Prefilled',
                errorText: 'Enter all 10 digits',
                onChanged: (value) {
                  setState(() => _prefilledValue = value);
                  debugPrint('Prefilled phone: $value');
                },
              ),
              value: _prefilledValue,
            ),

            _buildExampleSection(
              title: '6. Disabled',
              description: 'Read-only state with disabled styling',
              child: const CustomPhoneNumberField(
                labelText: 'Disabled Phone',
                isDisabled: true,
              ),
              value: 'Disabled state (no updates)',
            ),

            SizedBox(height: isMobile ? 24 : 32),
            _buildInfoPanel(isMobile),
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
          Text('Value: $value', style: Theme.of(context).textTheme.bodySmall),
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
            'Phone Input Rules',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildRuleItem('✓ Format:', '3 - 3 - 4 digits (total 10)'),
          _buildRuleItem('✓ Country:', 'Dropdown with default +91'),
          _buildRuleItem('✓ Autofocus:', 'Moves to next segment on completion'),
          _buildRuleItem('✓ Backspace:', 'Moves to previous when empty'),
          _buildRuleItem('✓ Paste:', 'Splits digits and trims extras'),
          const SizedBox(height: 8),
          _buildRuleItem('✗ Rejects:', 'Letters, spaces, special characters'),
          _buildRuleItem('✗ Rejects:', 'More than 10 digits (trims)'),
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
