import 'package:flutter/material.dart';
import '../widgets/custom_chip_with_remove_button.dart';

class ChipExamplesScreen extends StatefulWidget {
  const ChipExamplesScreen({super.key});

  @override
  State<ChipExamplesScreen> createState() => _ChipExamplesScreenState();
}

class _ChipExamplesScreenState extends State<ChipExamplesScreen> {
  final List<String> _chipsBasic = [
    'Home Loan',
    'Savings',
    'Investments',
    'Insurance',
  ];

  final List<String> _chipsScrollable = [
    'Equity',
    'Fixed Deposit',
    'Mutual Funds',
    'Retirement',
    'Wealth',
    'Tax Saver',
    'Gold',
    'NPS',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chip Examples'),
        backgroundColor: const Color(0xFFE3530F),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            title: '1. Basic Chips',
            description: 'Removable chips that wrap automatically.',
            child: CustomChipWithRemoveButton(
              chips: _chipsBasic,
              onChipRemoved: (index) {
                setState(() => _chipsBasic.removeAt(index));
              },
              isScrollable: false,
              isDisabled: false,
            ),
          ),
          const SizedBox(height: 32),
          _buildSection(
            title: '2. Scrollable Chips',
            description: 'Horizontal scroll when many chips are present.',
            child: CustomChipWithRemoveButton(
              chips: _chipsScrollable,
              onChipRemoved: (index) {
                setState(() => _chipsScrollable.removeAt(index));
              },
              isScrollable: true,
              isDisabled: false,
            ),
          ),
          const SizedBox(height: 32),
          _buildSection(
            title: '3. Disabled Chips',
            description: 'Removal disabled; shows disabled visual state.',
            child: CustomChipWithRemoveButton(
              chips: const ['Locked', 'Read-only', 'System'],
              onChipRemoved: (_) {},
              isScrollable: false,
              isDisabled: true,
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
