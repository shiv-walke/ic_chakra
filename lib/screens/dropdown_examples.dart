import 'package:flutter/material.dart';
import '../widgets/custom_dropdown.dart';
import '../models/dropdown_models.dart';
import '../config/text_styles.dart';

/// Example screen demonstrating CustomDropdown usage
class DropdownExamplesScreen extends StatefulWidget {
  const DropdownExamplesScreen({super.key});

  @override
  State<DropdownExamplesScreen> createState() => _DropdownExamplesScreenState();
}

class _DropdownExamplesScreenState extends State<DropdownExamplesScreen> {
  // Sample data
  final List<DropdownItem> countryItems = [
    DropdownItem(label: 'United States', value: 'US'),
    DropdownItem(label: 'United Kingdom', value: 'UK'),
    DropdownItem(label: 'Canada', value: 'CA'),
    DropdownItem(label: 'Australia', value: 'AU'),
    DropdownItem(label: 'Germany', value: 'DE'),
    DropdownItem(label: 'France', value: 'FR'),
    DropdownItem(label: 'India', value: 'IN'),
    DropdownItem(label: 'Japan', value: 'JP'),
    DropdownItem(label: 'Brazil', value: 'BR'),
    DropdownItem(label: 'South Africa', value: 'ZA'),
  ];

  final List<DropdownItem> cityItems = [
    DropdownItem(label: 'New York', value: 'NY'),
    DropdownItem(label: 'Los Angeles', value: 'LA'),
    DropdownItem(label: 'Chicago', value: 'CH'),
    DropdownItem(label: 'Houston', value: 'HO'),
    DropdownItem(label: 'Phoenix', value: 'PH'),
  ];

  final List<DropdownItem> skillItems = [
    DropdownItem(label: 'Flutter', value: 'flutter'),
    DropdownItem(label: 'React', value: 'react'),
    DropdownItem(label: 'Angular', value: 'angular'),
    DropdownItem(label: 'Vue.js', value: 'vue'),
    DropdownItem(label: 'Node.js', value: 'node'),
    DropdownItem(label: 'Python', value: 'python'),
    DropdownItem(label: 'Java', value: 'java'),
    DropdownItem(label: 'C#', value: 'csharp'),
  ];

  // State
  List<String> selectedCountry = [];
  List<String> selectedCity = [];
  List<String> selectedSkills = [];
  List<String> selectedRequiredCountry = [];
  String? countryError;

  void _validateCountry() {
    setState(() {
      if (selectedRequiredCountry.isEmpty) {
        countryError = 'Please select a country';
      } else {
        countryError = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final backgroundColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FB);
    final textColor = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF1F2937);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          'Dropdown Examples',
          style: AppTextStyles.labelLarge.copyWith(
            color: textColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: backgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'CustomDropdown Component',
              style: AppTextStyles.bodyLarge.copyWith(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'A reusable dropdown with search, single/multi-select, and validation support.',
              style: AppTextStyles.bodyMedium.copyWith(
                color: textColor.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 32),

            // Single Select Dropdown
            _buildSection(
              'Single Select Dropdown',
              'Select one country from the list',
              CustomDropdown(
                label: 'Country',
                items: countryItems,
                selectedValues: selectedCountry,
                onChanged: (values) {
                  setState(() {
                    selectedCountry = values;
                  });
                },
                hint: 'Select a country',
              ),
              selectedCountry.isEmpty
                  ? 'No country selected'
                  : 'Selected: ${countryItems.firstWhere((item) => item.value == selectedCountry.first).label}',
            ),

            const SizedBox(height: 32),

            // Single Select with Search
            _buildSection(
              'Single Select with Search',
              'Search and select a city',
              CustomDropdown(
                label: 'City',
                items: cityItems,
                selectedValues: selectedCity,
                onChanged: (values) {
                  setState(() {
                    selectedCity = values;
                  });
                },
                hint: 'Select a city',
                enableSearch: true,
                searchHint: 'Search cities...',
              ),
              selectedCity.isEmpty
                  ? 'No city selected'
                  : 'Selected: ${cityItems.firstWhere((item) => item.value == selectedCity.first).label}',
            ),

            const SizedBox(height: 32),

            // Multi-Select with Search
            _buildSection(
              'Multi-Select with Search',
              'Select multiple skills',
              CustomDropdown(
                label: 'Skills',
                items: skillItems,
                selectedValues: selectedSkills,
                onChanged: (values) {
                  setState(() {
                    selectedSkills = values;
                  });
                },
                hint: 'Select your skills',
                enableSearch: true,
                searchHint: 'Search skills...',
                isMultiSelect: true,
              ),
              selectedSkills.isEmpty
                  ? 'No skills selected'
                  : 'Selected: ${selectedSkills.map((value) => skillItems.firstWhere((item) => item.value == value).label).join(', ')}',
            ),

            const SizedBox(height: 32),

            // Required Dropdown with Validation
            _buildSection(
              'Required Dropdown with Validation',
              'This field is required and shows error state',
              CustomDropdown(
                label: 'Country',
                items: countryItems,
                selectedValues: selectedRequiredCountry,
                onChanged: (values) {
                  setState(() {
                    selectedRequiredCountry = values;
                    countryError = null;
                  });
                },
                hint: 'Select a country',
                isRequired: true,
                errorText: countryError,
              ),
              null,
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: _validateCountry,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE3530F),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Validate Required Field',
                style: AppTextStyles.buttonText.copyWith(color: Colors.white),
              ),
            ),

            const SizedBox(height: 32),

            // Disabled Dropdown
            _buildSection(
              'Disabled Dropdown',
              'This dropdown is disabled',
              CustomDropdown(
                label: 'Disabled',
                items: countryItems,
                selectedValues: [],
                onChanged: (values) {},
                hint: 'Cannot select',
                enabled: false,
              ),
              'This dropdown is disabled and cannot be interacted with',
            ),

            const SizedBox(height: 32),

            // Max Width Dropdown
            _buildSection(
              'Constrained Width Dropdown',
              'This dropdown has a maximum width of 300px',
              CustomDropdown(
                label: 'Constrained Width',
                items: countryItems,
                selectedValues: [],
                onChanged: (values) {},
                hint: 'Select a country',
                maxWidth: 300,
              ),
              null,
            ),

            const SizedBox(height: 32),

            // Usage Information
            _buildUsageInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    String title,
    String description,
    Widget dropdown,
    String? statusText,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF1F2937);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.labelLarge.copyWith(
            color: textColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: AppTextStyles.bodySmall.copyWith(
            color: textColor.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 16),
        dropdown,
        if (statusText != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE3530F).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color(0xFFE3530F).withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 16,
                  color: const Color(0xFFE3530F),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    statusText,
                    style: AppTextStyles.bodySmall.copyWith(color: textColor),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildUsageInfo() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF1F2937);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE3530F).withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE3530F).withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Component Features',
            style: AppTextStyles.labelLarge.copyWith(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          _buildFeatureItem('✓ Single and multi-select modes'),
          _buildFeatureItem('✓ Optional search functionality'),
          _buildFeatureItem('✓ Real-time filtering'),
          _buildFeatureItem('✓ Validation with error states'),
          _buildFeatureItem('✓ Dynamic border colors (error, valid, focused)'),
          _buildFeatureItem('✓ Disabled state support'),
          _buildFeatureItem('✓ Required field indicator'),
          _buildFeatureItem('✓ Maximum width constraint'),
          _buildFeatureItem('✓ Responsive layout'),
          _buildFeatureItem('✓ FlutterFlow compatible'),
          const SizedBox(height: 12),
          Text(
            'Usage:',
            style: AppTextStyles.bodyMedium.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '''CustomDropdown(
  label: 'Country',
  items: countryItems,
  selectedValues: selectedCountry,
  onChanged: (values) {
    setState(() => selectedCountry = values);
  },
  enableSearch: true,
  isMultiSelect: false,
)''',
              style: AppTextStyles.bodySmall.copyWith(
                fontFamily: 'Courier',
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF1F2937);

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: AppTextStyles.bodySmall.copyWith(color: textColor),
      ),
    );
  }
}
