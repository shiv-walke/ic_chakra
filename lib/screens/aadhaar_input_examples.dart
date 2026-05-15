import 'package:flutter/material.dart';
import '../widgets/custom_aadhaar_input.dart';

/// Example screen demonstrating CustomAadhaarInput usage scenarios
class AadhaarInputExamplesScreen extends StatefulWidget {
  const AadhaarInputExamplesScreen({super.key});

  @override
  State<AadhaarInputExamplesScreen> createState() =>
      _AadhaarInputExamplesScreenState();
}

class _AadhaarInputExamplesScreenState
    extends State<AadhaarInputExamplesScreen> {
  String _basic = '';
  String _noPaste = '';
  String _customError = '';
  String _validation = '';

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(title: const Text('Aadhaar Input Examples')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 12.0 : 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: isMobile ? 16 : 24),
            _buildExampleSection(
              title: '1. Basic (4-4-4)',
              description: 'Standard Aadhaar input with copy/paste enabled',
              child: CustomAadhaarInput(
                labelText: 'Aadhaar Number',
                onChanged: (v) => setState(() => _basic = v),
                onCompleted: (v) => ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Aadhaar Complete: $v'))),
              ),
              value: _basic,
            ),

            _buildExampleSection(
              title: '2. No Copy/Paste Allowed',
              description: 'Blocks paste and selection toolbar for security',
              child: CustomAadhaarInput(
                labelText: 'Secure Aadhaar',
                allowCopyPaste: false,
                onChanged: (v) => setState(() => _noPaste = v),
                onCompleted: (v) => debugPrint('NoPaste completed: $v'),
              ),
              value: _noPaste,
            ),

            _buildExampleSection(
              title: '3. Custom Error Message',
              description: 'Displays custom validation error until complete',
              child: CustomAadhaarInput(
                labelText: 'Aadhaar (Custom Error)',
                errorText: 'Please enter all 12 digits',
                onChanged: (v) => setState(() => _customError = v),
              ),
              value: _customError,
            ),

            _buildExampleSection(
              title: '4. Disabled',
              description: 'Read-only state with disabled styling',
              child: const CustomAadhaarInput(
                labelText: 'Disabled Aadhaar',
                isDisabled: true,
              ),
              value: 'Disabled state (no updates)',
            ),

            _buildExampleSection(
              title: '5. Real-time Validation',
              description: 'Shows validation status as you type',
              child: StatefulBuilder(
                builder: (context, setState) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomAadhaarInput(
                        labelText: 'Aadhaar Number',
                        onChanged: (v) => setState(() => _validation = v),
                        onCompleted: (v) =>
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Valid Aadhaar: $v'),
                                backgroundColor: Colors.green,
                              ),
                            ),
                      ),
                      const SizedBox(height: 12),
                      _validationPanel(_validation.length == 12, _validation),
                    ],
                  );
                },
              ),
              value: _validation,
            ),

            SizedBox(height: isMobile ? 24 : 32),
            _buildInfoPanel(isMobile),
          ],
        ),
      ),
    );
  }

  Widget _validationPanel(bool isValid, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isValid
            ? Colors.green.withOpacity(0.1)
            : Colors.grey.withOpacity(0.1),
        border: Border.all(color: isValid ? Colors.green : Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.info,
            color: isValid ? Colors.green : Colors.grey,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isValid ? 'Valid Aadhaar' : 'Incomplete Aadhaar',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isValid ? Colors.green : Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (value.isNotEmpty)
                  Text(
                    'Current: $value (${value.length}/12)',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                  ),
              ],
            ),
          ),
        ],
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
            'Aadhaar Input Rules',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _rule('✓ Format:', '4 - 4 - 4 digits (total 12)'),
          _rule('✓ Input:', 'Digits only (0–9), no spaces or letters'),
          _rule('✓ Autofocus:', 'Moves to next segment on completion'),
          _rule('✓ Backspace:', 'Deletes or moves to previous when empty'),
          _rule('✓ Paste:', 'Splits 12 digits and trims extras'),
          const SizedBox(height: 8),
          _rule('✗ Rejects:', 'Letters, spaces, special characters'),
        ],
      ),
    );
  }

  Widget _rule(String label, String text) {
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
            child: Text(text, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
