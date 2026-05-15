import 'package:flutter/material.dart';
import '../widgets/custom_pan_input.dart';

/// Example screen demonstrating CustomPANInput usage scenarios
class PanInputExamplesScreen extends StatefulWidget {
  const PanInputExamplesScreen({super.key});

  @override
  State<PanInputExamplesScreen> createState() => _PanInputExamplesScreenState();
}

class _PanInputExamplesScreenState extends State<PanInputExamplesScreen> {
  String _basicPAN = '';
  String _noPastePAN = '';
  String _customErrorPAN = '';
  String _validationPAN = '';
  bool _basicValid = false;
  bool _noPasteValid = false;
  bool _customErrorValid = false;
  bool _validationValid = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(title: const Text('PAN Input Examples')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 12.0 : 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: isMobile ? 16 : 24),
            _buildExampleSection(
              title: '1. Basic PAN (4-3-3 format)',
              description:
                  'Standard segmented PAN input with copy/paste enabled',
              child: CustomPANInput(
                labelText: 'Enter PAN',
                onChanged: (value) {
                  setState(() => _basicPAN = value);
                  debugPrint('Basic PAN: $value');
                },
                onCompleted: (value) {
                  debugPrint('PAN completed: $value');
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('PAN Verified: $value')),
                  );
                },
                onValidationChanged: (isValid) {
                  setState(() => _basicValid = isValid);
                },
              ),
              value: _basicPAN,
              isValid: _basicValid,
            ),

            _buildExampleSection(
              title: '2. No Copy/Paste Allowed',
              description: 'Blocks paste and selection toolbar for security',
              child: CustomPANInput(
                labelText: 'Secure PAN',
                allowCopyPaste: false,
                onChanged: (value) {
                  setState(() => _noPastePAN = value);
                  debugPrint('No paste PAN: $value');
                },
                onValidationChanged: (isValid) {
                  setState(() => _noPasteValid = isValid);
                },
              ),
              value: _noPastePAN,
              isValid: _noPasteValid,
            ),

            _buildExampleSection(
              title: '3. Custom Error Message',
              description: 'Shows custom validation error text',
              child: CustomPANInput(
                labelText: 'PAN Number',
                errorText: 'Invalid PAN format. Expected: AAAA999AAA',
                onChanged: (value) {
                  setState(() => _customErrorPAN = value);
                  debugPrint('Custom error PAN: $value');
                },
                onValidationChanged: (isValid) {
                  setState(() => _customErrorValid = isValid);
                },
              ),
              value: _customErrorPAN,
              isValid: _customErrorValid,
            ),

            _buildExampleSection(
              title: '4. Disabled PAN',
              description: 'Read-only state with disabled styling',
              child: const CustomPANInput(
                labelText: 'Disabled PAN',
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
                    children: [
                      CustomPANInput(
                        labelText: 'Enter PAN',
                        onChanged: (value) {
                          setState(() => _validationPAN = value);
                        },
                        onCompleted: (value) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Valid PAN: $value'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                        onValidationChanged: (isValid) {
                          setState(() => _validationValid = isValid);
                        },
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _validationValid
                              ? Colors.green.withOpacity(0.1)
                              : Colors.grey.withOpacity(0.1),
                          border: Border.all(
                            color: _validationValid
                                ? Colors.green
                                : Colors.grey,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              _validationValid
                                  ? Icons.check_circle
                                  : Icons.info,
                              color: _validationValid
                                  ? Colors.green
                                  : Colors.grey,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _validationValid
                                        ? 'Valid PAN'
                                        : 'Incomplete PAN',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: _validationValid
                                              ? Colors.green
                                              : Colors.grey,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                  if (_validationPAN.isNotEmpty)
                                    Text(
                                      'Current: $_validationPAN (${_validationPAN.length}/10)',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(color: Colors.grey[600]),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              value: _validationPAN,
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
    bool? isValid,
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
          if (isValid != null)
            Text(
              'Valid: ${isValid ? 'Yes' : 'No'}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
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
            'PAN Input Rules',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildRuleItem(
            '✓ Format:',
            '4 alphanumeric - 3 alphanumeric - 3 alphanumeric (total 10)',
          ),
          _buildRuleItem(
            '✓ Segment 1:',
            'Letters & digits (A-Z, 0-9) - auto-uppercase',
          ),
          _buildRuleItem(
            '✓ Segment 2:',
            'Letters & digits (A-Z, 0-9) - auto-uppercase',
          ),
          _buildRuleItem(
            '✓ Segment 3:',
            'Letters & digits (A-Z, 0-9) - auto-uppercase',
          ),
          _buildRuleItem('✓ Autofocus:', 'Moves to next segment on completion'),
          _buildRuleItem('✓ Backspace:', 'Moves to previous when empty'),
          _buildRuleItem('✓ Paste:', 'Splits 10-char input into 4-3-3 format'),
          const SizedBox(height: 8),
          _buildRuleItem('✗ Rejects:', 'Special characters and spaces'),
          _buildRuleItem('✗ Rejects:', 'More than specified segment length'),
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
