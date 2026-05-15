import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';

/// Example screen demonstrating CustomTextField usage
class TextFieldExamples extends StatefulWidget {
  const TextFieldExamples({super.key});

  @override
  State<TextFieldExamples> createState() => _TextFieldExamplesState();
}

class _TextFieldExamplesState extends State<TextFieldExamples> {
  late TextEditingController basicController;
  late TextEditingController maxLengthController;
  late TextEditingController noPasteController;
  late TextEditingController disabledController;

  String? basicValue;
  String? maxLengthValue;
  String? noPasteValue;

  @override
  void initState() {
    super.initState();
    basicController = TextEditingController();
    maxLengthController = TextEditingController();
    noPasteController = TextEditingController();
    disabledController = TextEditingController(text: 'Disabled state');
  }

  @override
  void dispose() {
    basicController.dispose();
    maxLengthController.dispose();
    noPasteController.dispose();
    disabledController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('TextField Examples'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              title: 'Basic with allowed specials ("&\'- ")',
              child: CustomTextField(
                controller: basicController,
                labelText: 'Customer Name',
                hintText: 'Enter name',
                allowedSpecialCharacters: "&'- ",
                allowCopyPaste: true,
                onChanged: (v) => setState(() => basicValue = v),
              ),
              value: basicValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Max length 20, digits + hyphen only',
              child: CustomTextField(
                controller: maxLengthController,
                labelText: 'Account Reference',
                hintText: 'Digits and hyphen',
                maxLength: 20,
                allowedSpecialCharacters: '-',
                allowCopyPaste: true,
                onChanged: (v) => setState(() => maxLengthValue = v),
              ),
              value: maxLengthValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Copy/Paste disabled, allow space and comma',
              child: CustomTextField(
                controller: noPasteController,
                labelText: 'City List',
                hintText: 'e.g., Mumbai, Delhi',
                allowedSpecialCharacters: ' ,',
                allowCopyPaste: false,
                onChanged: (v) => setState(() => noPasteValue = v),
              ),
              value: noPasteValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Disabled state',
              child: CustomTextField(
                controller: disabledController,
                labelText: 'Disabled Input',
                hintText: 'Cannot edit',
                allowedSpecialCharacters: '',
                isDisabled: true,
              ),
              value: disabledController.text,
              isMobile: isMobile,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required Widget child,
    required bool isMobile,
    String? value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Mulish',
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: isMobile ? 10 : 12),
        child,
        if (value != null && value.isNotEmpty) ...[
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.05),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              'Value: $value',
              style: const TextStyle(
                fontFamily: 'Mulish',
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
