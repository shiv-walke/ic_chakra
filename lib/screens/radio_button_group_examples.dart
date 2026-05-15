import 'package:flutter/material.dart';
import '../widgets/custom_radio_button_group.dart';

class RadioButtonGroupExamplesScreen extends StatefulWidget {
  const RadioButtonGroupExamplesScreen({super.key});

  @override
  State<RadioButtonGroupExamplesScreen> createState() =>
      _RadioButtonGroupExamplesScreenState();
}

class _RadioButtonGroupExamplesScreenState
    extends State<RadioButtonGroupExamplesScreen> {
  String? _selectedBasic = 'Savings';
  String? _selectedHorizontal = 'Gold';
  final String? _selectedDisabled = 'Locked';
  String? _selectedError; // start as null to show error

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Radio Button Group Examples'),
        backgroundColor: const Color(0xFFE3530F),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            title: '1. Basic (Vertical)',
            description: 'Standard radio group in a column layout.',
            child: CustomRadioButtonGroup(
              options: const ['Savings', 'Current', 'Salary', 'NRE'],
              selectedValue: _selectedBasic,
              labelText: 'Account Type',
              onChanged: (value) => setState(() => _selectedBasic = value),
            ),
          ),
          const SizedBox(height: 32),
          _buildSection(
            title: '2. Horizontal Wrap',
            description:
                'Wrap layout that flows to next line on small screens.',
            child: CustomRadioButtonGroup(
              options: const [
                'Equity',
                'Debt',
                'Hybrid',
                'Gold',
                'International',
                'Tax Saver',
              ],
              selectedValue: _selectedHorizontal,
              isHorizontal: true,
              labelText: 'Investment Type',
              onChanged: (value) => setState(() => _selectedHorizontal = value),
            ),
          ),
          const SizedBox(height: 32),
          _buildSection(
            title: '3. Disabled Group',
            description: 'All options disabled with a preset selection.',
            child: CustomRadioButtonGroup(
              options: const ['Locked', 'Read Only', 'System'],
              selectedValue: _selectedDisabled,
              isDisabled: true,
              labelText: 'Permissions',
              onChanged: (_) {},
            ),
          ),
          const SizedBox(height: 32),
          _buildSection(
            title: '4. With Error Text',
            description: 'Shows validation message when nothing is selected.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomRadioButtonGroup(
                  options: const ['Email', 'SMS', 'Push'],
                  selectedValue: _selectedError,
                  labelText: 'Preferred Notification',
                  errorText: _selectedError == null
                      ? 'Please select a notification method'
                      : null,
                  onChanged: (value) => setState(() => _selectedError = value),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => setState(() => _selectedError = null),
                  child: const Text('Clear Selection'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          _buildSection(
            title: '5. Long Labels',
            description: 'Prevents overflow and truncates gracefully.',
            child: CustomRadioButtonGroup(
              options: const [
                'This is a very long radio label that should gracefully truncate on smaller screens',
                'Another very long label to verify wrapping behavior in horizontal mode',
              ],
              selectedValue: null,
              isHorizontal: true,
              labelText: 'Long Options',
              onChanged: (_) {},
            ),
          ),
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
}
