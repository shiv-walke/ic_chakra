import 'package:flutter/material.dart';
import '../widgets/custom_alphabet_text_field.dart';

/// Example screen demonstrating CustomAlphabetTextField usage
class AlphabetTextFieldExamples extends StatefulWidget {
  const AlphabetTextFieldExamples({super.key});

  @override
  State<AlphabetTextFieldExamples> createState() =>
      _AlphabetTextFieldExamplesState();
}

class _AlphabetTextFieldExamplesState extends State<AlphabetTextFieldExamples> {
  late TextEditingController basicController;
  late TextEditingController nameController;
  late TextEditingController cityController;
  late TextEditingController companyController;
  late TextEditingController noPasteController;
  late TextEditingController disabledController;

  String? basicValue;
  String? nameValue;
  String? cityValue;
  String? companyValue;
  String? noPasteValue;

  @override
  void initState() {
    super.initState();
    basicController = TextEditingController();
    nameController = TextEditingController();
    cityController = TextEditingController();
    companyController = TextEditingController();
    noPasteController = TextEditingController();
    disabledController = TextEditingController(text: 'John Doe');
  }

  @override
  void dispose() {
    basicController.dispose();
    nameController.dispose();
    cityController.dispose();
    companyController.dispose();
    noPasteController.dispose();
    disabledController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alphabet TextField Examples'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              title: 'Basic Alphabets Only (A-Z, a-z)',
              child: CustomAlphabetTextField(
                controller: basicController,
                labelText: 'First Name',
                hintText: 'Enter first name',
                maxLength: 20,
                allowSpaces: false,
                allowedSpecialCharacters: '',
                allowCopyPaste: true,
                onChanged: (v) => setState(() => basicValue = v),
              ),
              value: basicValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Full Name with Spaces',
              child: CustomAlphabetTextField(
                controller: nameController,
                labelText: 'Full Name',
                hintText: 'Enter full name',
                maxLength: 50,
                allowSpaces: true,
                allowedSpecialCharacters: '',
                allowCopyPaste: true,
                onChanged: (v) => setState(() => nameValue = v),
              ),
              value: nameValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'City Name with Hyphen (e.g., New-York)',
              child: CustomAlphabetTextField(
                controller: cityController,
                labelText: 'City',
                hintText: 'e.g., New-York or Los-Angeles',
                maxLength: 50,
                allowSpaces: false,
                allowedSpecialCharacters: '-',
                allowCopyPaste: true,
                onChanged: (v) => setState(() => cityValue = v),
              ),
              value: cityValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Company Name with Spaces & Apostrophe',
              child: CustomAlphabetTextField(
                controller: companyController,
                labelText: 'Company Name',
                hintText: "e.g., Apple Inc.'s division",
                maxLength: 60,
                allowSpaces: true,
                allowedSpecialCharacters: "'.",
                allowCopyPaste: true,
                onChanged: (v) => setState(() => companyValue = v),
              ),
              value: companyValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Copy/Paste Disabled',
              child: CustomAlphabetTextField(
                controller: noPasteController,
                labelText: 'Username',
                hintText: 'Type only, no paste',
                maxLength: 25,
                allowSpaces: false,
                allowedSpecialCharacters: '',
                allowCopyPaste: false,
                onChanged: (v) => setState(() => noPasteValue = v),
              ),
              value: noPasteValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Disabled State',
              child: CustomAlphabetTextField(
                controller: disabledController,
                labelText: 'Display Name',
                hintText: 'Cannot edit',
                allowSpaces: true,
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
