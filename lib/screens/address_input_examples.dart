import 'package:flutter/material.dart';
import '../widgets/custom_multiple_address_input.dart';

/// Example page demonstrating the CustomMultipleAddressInput component.
///
/// Shows various use cases:
/// - Basic usage with single address
/// - Pre-filled addresses
/// - Limited max addresses
/// - Disabled state
/// - Real-time validation feedback
class AddressInputExamplesScreen extends StatefulWidget {
  const AddressInputExamplesScreen({super.key});

  @override
  State<AddressInputExamplesScreen> createState() =>
      _AddressInputExamplesScreenState();
}

class _AddressInputExamplesScreenState
    extends State<AddressInputExamplesScreen> {
  List<Map<String, String>> _basicAddresses = [];
  List<Map<String, String>> _prefilledAddresses = [];
  List<Map<String, String>> _limitedAddresses = [];
  List<Map<String, String>> _validationAddresses = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Multiple Address Input Examples'),
        backgroundColor: const Color(0xFFE3530F),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            title: '1. Basic Address Input',
            description: 'Single address, all fields enabled',
            child: CustomMultipleAddressInput(
              labelText: 'Addresses',
              onChanged: (addresses) {
                setState(() {
                  _basicAddresses = addresses;
                });
              },
            ),
          ),
          if (_basicAddresses.isNotEmpty) _buildOutput(_basicAddresses),

          const Divider(height: 40),

          _buildSection(
            title: '2. Pre-filled Addresses',
            description: 'Component with existing address data',
            child: CustomMultipleAddressInput(
              labelText: 'Your Addresses',
              initialAddresses: [
                {
                  'type': 'Home',
                  'line1': '123 Main Street',
                  'line2': 'Apt 4B',
                  'city': 'Mumbai',
                  'state': 'Maharashtra',
                  'country': 'India',
                  'pincode': '400001',
                },
                {
                  'type': 'Office',
                  'line1': '456 Corporate Plaza',
                  'line2': 'Floor 12',
                  'city': 'Bangalore',
                  'state': 'Karnataka',
                  'country': 'India',
                  'pincode': '560034',
                },
              ],
              onChanged: (addresses) {
                setState(() {
                  _prefilledAddresses = addresses;
                });
              },
            ),
          ),
          if (_prefilledAddresses.isNotEmpty) _buildOutput(_prefilledAddresses),

          const Divider(height: 40),

          _buildSection(
            title: '3. Limited Addresses (Max 2)',
            description: 'Component limited to maximum 2 addresses',
            child: CustomMultipleAddressInput(
              labelText: 'Addresses (Max 2)',
              maxAddresses: 2,
              onChanged: (addresses) {
                setState(() {
                  _limitedAddresses = addresses;
                });
              },
            ),
          ),
          if (_limitedAddresses.isNotEmpty) _buildOutput(_limitedAddresses),

          const Divider(height: 40),

          _buildSection(
            title: '4. Disabled State',
            description: 'Component in read-only disabled state',
            child: CustomMultipleAddressInput(
              labelText: 'Registered Addresses',
              isDisabled: true,
              initialAddresses: [
                {
                  'type': 'Home',
                  'line1': '789 Park Avenue',
                  'line2': '',
                  'city': 'Delhi',
                  'state': 'Delhi',
                  'country': 'India',
                  'pincode': '110001',
                },
              ],
              onChanged: (_) {},
            ),
          ),

          const Divider(height: 40),

          _buildSection(
            title: '5. Real-time Validation',
            description:
                'Shows validation errors for required fields when empty',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomMultipleAddressInput(
                  labelText: 'Delivery Addresses',
                  onChanged: (addresses) {
                    setState(() {
                      _validationAddresses = addresses;
                    });
                  },
                ),
                const SizedBox(height: 16),
                _buildValidationPanel(),
              ],
            ),
          ),
          if (_validationAddresses.isNotEmpty)
            _buildOutput(_validationAddresses),

          const SizedBox(height: 40),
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

  Widget _buildOutput(List<Map<String, String>> addresses) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Current Addresses:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Mulish',
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          ...addresses.asMap().entries.map((entry) {
            final index = entry.key;
            final address = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                '${index + 1}. [${address['type']}] ${address['line1']}, '
                '${address['line2']?.isNotEmpty == true ? '${address['line2']}, ' : ''}'
                '${address['city']}, ${address['state']}, ${address['country']}, '
                '${address['pincode']}',
                style: const TextStyle(fontSize: 12, fontFamily: 'Mulish'),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildValidationPanel() {
    final allValid = _validationAddresses.every((address) {
      return address['line1']?.isNotEmpty == true &&
          address['city']?.isNotEmpty == true &&
          address['state']?.isNotEmpty == true &&
          address['country']?.isNotEmpty == true &&
          address['pincode']?.isNotEmpty == true;
    });

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: allValid ? Colors.green[50] : Colors.orange[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: allValid ? Colors.green : Colors.orange,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            allValid ? Icons.check_circle : Icons.warning,
            color: allValid ? Colors.green : Colors.orange,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              allValid
                  ? 'All addresses are complete'
                  : 'Please fill all required fields (marked with *)',
              style: TextStyle(
                fontSize: 12,
                fontFamily: 'Mulish',
                color: allValid ? Colors.green[900] : Colors.orange[900],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
