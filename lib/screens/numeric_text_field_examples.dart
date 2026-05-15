import 'package:flutter/material.dart';
import '../widgets/custom_numeric_text_field.dart';

/// Example screen demonstrating CustomNumericTextField usage
class NumericTextFieldExamples extends StatefulWidget {
  const NumericTextFieldExamples({super.key});

  @override
  State<NumericTextFieldExamples> createState() =>
      _NumericTextFieldExamplesState();
}

class _NumericTextFieldExamplesState extends State<NumericTextFieldExamples> {
  late TextEditingController integerController;
  late TextEditingController decimalController;
  late TextEditingController negativeController;
  late TextEditingController currencyController;
  late TextEditingController percentageController;
  late TextEditingController disabledController;

  String? integerValue;
  String? decimalValue;
  String? negativeValue;
  String? currencyValue;
  String? percentageValue;

  @override
  void initState() {
    super.initState();
    integerController = TextEditingController();
    decimalController = TextEditingController();
    negativeController = TextEditingController();
    currencyController = TextEditingController();
    percentageController = TextEditingController();
    disabledController = TextEditingController(text: '12345.67');
  }

  @override
  void dispose() {
    integerController.dispose();
    decimalController.dispose();
    negativeController.dispose();
    currencyController.dispose();
    percentageController.dispose();
    disabledController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Numeric TextField Examples'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              title: 'Integer Only (0-9)',
              child: CustomNumericTextField(
                controller: integerController,
                labelText: 'Age',
                hintText: 'Enter age (digits only)',
                maxLength: 3,
                allowDecimal: false,
                allowNegative: false,
                allowCopyPaste: true,
                onChanged: (v) => setState(() => integerValue = v),
              ),
              value: integerValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Decimal Numbers (2 decimal places)',
              child: CustomNumericTextField(
                controller: decimalController,
                labelText: 'Price',
                hintText: 'Enter price (e.g., 99.99)',
                allowDecimal: true,
                decimalPlaces: 2,
                allowNegative: false,
                allowCopyPaste: true,
                onChanged: (v) => setState(() => decimalValue = v),
              ),
              value: decimalValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Negative Numbers Allowed',
              child: CustomNumericTextField(
                controller: negativeController,
                labelText: 'Temperature',
                hintText: 'e.g., -10.5 or 25.3',
                allowDecimal: true,
                decimalPlaces: 1,
                allowNegative: true,
                allowCopyPaste: true,
                onChanged: (v) => setState(() => negativeValue = v),
              ),
              value: negativeValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Currency Format (max 10 digits, 2 decimals)',
              child: CustomNumericTextField(
                controller: currencyController,
                labelText: 'Amount (₹)',
                hintText: 'e.g., 9999.99',
                maxLength: 13, // 10 digits + 1 decimal point + 2 decimals
                allowDecimal: true,
                decimalPlaces: 2,
                allowNegative: false,
                allowCopyPaste: true,
                onChanged: (v) => setState(() => currencyValue = v),
              ),
              value: currencyValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Percentage (0-100, max 1 decimal)',
              child: CustomNumericTextField(
                controller: percentageController,
                labelText: 'Discount %',
                hintText: 'Enter 0-100',
                maxLength: 6, // 3 digits + 1 decimal point + 1 decimal
                allowDecimal: true,
                decimalPlaces: 1,
                allowNegative: false,
                allowCopyPaste: true,
                onChanged: (v) => setState(() => percentageValue = v),
              ),
              value: percentageValue,
              isMobile: isMobile,
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: 'Disabled State',
              child: CustomNumericTextField(
                controller: disabledController,
                labelText: 'Account Balance',
                hintText: 'Cannot edit',
                allowDecimal: true,
                decimalPlaces: 2,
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
              color: Colors.green.withOpacity(0.05),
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
