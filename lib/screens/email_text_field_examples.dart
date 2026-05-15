import 'package:flutter/material.dart';
import '../widgets/custom_email_text_field.dart';

/// Example screen demonstrating CustomEmailTextField usage scenarios
class EmailTextFieldExamplesScreen extends StatefulWidget {
  const EmailTextFieldExamplesScreen({super.key});

  @override
  State<EmailTextFieldExamplesScreen> createState() =>
      _EmailTextFieldExamplesScreenState();
}

class _EmailTextFieldExamplesScreenState
    extends State<EmailTextFieldExamplesScreen> {
  late TextEditingController _basicController;
  late TextEditingController _withSpecialCharsController;
  late TextEditingController _longEmailController;
  late TextEditingController _noPasteController;
  late TextEditingController _disabledController;
  late TextEditingController _preffilledController;

  @override
  void initState() {
    super.initState();
    _basicController = TextEditingController();
    _withSpecialCharsController = TextEditingController();
    _longEmailController = TextEditingController();
    _noPasteController = TextEditingController();
    _disabledController = TextEditingController(text: 'user@example.com');
    _preffilledController = TextEditingController(
      text: 'demo+test@company.com',
    );
  }

  @override
  void dispose() {
    _basicController.dispose();
    _withSpecialCharsController.dispose();
    _longEmailController.dispose();
    _noPasteController.dispose();
    _disabledController.dispose();
    _preffilledController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(title: const Text('Email TextField Examples')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 12.0 : 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: isMobile ? 16 : 24),
            // Example 1: Basic Email Input
            _buildExampleSection(
              title: '1. Basic Email Input',
              description: 'Standard email field with validation',
              child: CustomEmailTextField(
                controller: _basicController,
                labelText: 'Email Address',
                hintText: 'example@company.com',
                onChanged: (value) {
                  debugPrint('Email changed: $value');
                },
              ),
            ),

            // Example 2: Email with Special Characters
            _buildExampleSection(
              title: '2. Email with Special Characters',
              description: 'Allows . _ % + - in local part',
              child: CustomEmailTextField(
                controller: _withSpecialCharsController,
                labelText: 'Special Chars Allowed',
                hintText: 'user+tag.name_123@company.co.uk',
                onChanged: (value) {
                  debugPrint('Email with special chars: $value');
                },
              ),
            ),

            SizedBox(height: isMobile ? 16 : 24),

            // Example 3: Long Email with Max Length
            _buildExampleSection(
              title: '3. Email with Max Length',
              description: 'Limited to 254 characters (RFC 5321)',
              child: CustomEmailTextField(
                controller: _longEmailController,
                labelText: 'Email (Max 254 chars)',
                hintText: 'verylongemailaddress@verylongdomainname.co.uk',
                maxLength: 254,
                onChanged: (value) {
                  debugPrint('Long email: $value');
                },
              ),
            ),

            SizedBox(height: isMobile ? 16 : 24),

            // Example 4: No Copy/Paste
            _buildExampleSection(
              title: '4. No Copy/Paste Allowed',
              description: 'Copy and paste are disabled via keyboard shortcuts',
              child: CustomEmailTextField(
                controller: _noPasteController,
                labelText: 'Type Only (No Paste)',
                hintText: 'secure@company.com',
                allowCopyPaste: false,
                onChanged: (value) {
                  debugPrint('No paste email: $value');
                },
              ),
            ),

            SizedBox(height: isMobile ? 16 : 24),

            // Example 5: Prefilled Email
            _buildExampleSection(
              title: '5. Prefilled Email',
              description: 'Email field with initial value',
              child: CustomEmailTextField(
                controller: _preffilledController,
                labelText: 'Prefilled Email',
                onChanged: (value) {
                  debugPrint('Prefilled email: $value');
                },
              ),
            ),

            SizedBox(height: isMobile ? 16 : 24),

            // Example 6: Disabled Email Field
            _buildExampleSection(
              title: '6. Disabled Email Field',
              description: 'Read-only email field (cannot be edited)',
              child: CustomEmailTextField(
                controller: _disabledController,
                labelText: 'Disabled Email',
                isDisabled: true,
                onChanged: (value) {
                  debugPrint('Disabled email (no change): $value');
                },
              ),
            ),

            SizedBox(height: isMobile ? 16 : 24),

            // Information Panel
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
  }) {
    return Column(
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
      ],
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
            'Email Validation Rules',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildRuleItem('✓ Allows:', 'Alphanumerics (a-z, A-Z, 0-9)'),
          _buildRuleItem('✓ Allows:', 'Special characters: . _ % + -'),
          _buildRuleItem('✓ Allows:', 'Exactly one @ symbol'),
          _buildRuleItem('✓ Allows:', 'Multiple domain levels (co.uk, etc.)'),
          const SizedBox(height: 8),
          _buildRuleItem('✗ Rejects:', 'Spaces anywhere in email'),
          _buildRuleItem('✗ Rejects:', 'Multiple @ symbols'),
          _buildRuleItem('✗ Rejects:', 'Empty local part (before @)'),
          _buildRuleItem('✗ Rejects:', 'Empty domain (after @)'),
          _buildRuleItem('✗ Rejects:', 'Dots at start/end of parts'),
          _buildRuleItem('✗ Rejects:', 'Consecutive dots (..)'),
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
