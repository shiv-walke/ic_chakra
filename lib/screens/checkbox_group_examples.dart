import 'package:flutter/material.dart';
import '../widgets/custom_checkbox_group.dart';

/// Example usage screen for CustomCheckboxGroup component
///
/// Demonstrates various configurations:
/// 1. Simple vertical checkbox group
/// 2. Checkbox group with label
/// 3. Checkbox group with error state
/// 4. Disabled checkbox group
/// 5. Horizontal checkbox group
/// 6. Checkbox group with complex state management
class CheckboxGroupExamples extends StatefulWidget {
  const CheckboxGroupExamples({super.key});

  @override
  State<CheckboxGroupExamples> createState() => _CheckboxGroupExamplesState();
}

class _CheckboxGroupExamplesState extends State<CheckboxGroupExamples> {
  // Example 1: Simple vertical checkbox group
  List<String> example1Selected = [];

  // Example 2: With label
  List<String> example2Selected = [];

  // Example 3: With error state
  List<String> example3Selected = [];
  bool example3HasError = false;

  // Example 4: Disabled state
  List<String> example4Selected = ['Option A', 'Option B'];

  // Example 5: Horizontal layout
  List<String> example5Selected = [];

  // Example 6: Complex state management
  List<String> example6Selected = [];
  String example6Status = 'Not submitted';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkbox Group Examples'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Example 1: Simple vertical checkbox group
            _buildExampleSection(
              title: 'Example 1: Simple Vertical Checkbox Group',
              child: CustomCheckboxGroup(
                options: const ['Option A', 'Option B', 'Option C'],
                selectedValues: example1Selected,
                onChanged: (values) {
                  setState(() => example1Selected = values);
                },
              ),
              selectedValues: example1Selected,
            ),
            const SizedBox(height: 32),

            // Example 2: Checkbox group with label
            _buildExampleSection(
              title: 'Example 2: With Group Label',
              child: CustomCheckboxGroup(
                options: const ['Flutter', 'Dart', 'Firebase', 'Riverpod'],
                selectedValues: example2Selected,
                onChanged: (values) {
                  setState(() => example2Selected = values);
                },
                groupLabel: 'Technologies',
              ),
              selectedValues: example2Selected,
            ),
            const SizedBox(height: 32),

            // Example 3: With error state
            _buildExampleSection(
              title: 'Example 3: Error State',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomCheckboxGroup(
                    options: const ['Accept Terms', 'Accept Privacy Policy'],
                    selectedValues: example3Selected,
                    onChanged: (values) {
                      setState(() {
                        example3Selected = values;
                        example3HasError = false;
                      });
                    },
                    groupLabel: 'Agreements',
                    isError: example3HasError,
                    errorText: 'Please accept all agreements',
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        example3HasError = example3Selected.length < 2;
                      });
                    },
                    child: const Text('Validate'),
                  ),
                ],
              ),
              selectedValues: example3Selected,
            ),
            const SizedBox(height: 32),

            // Example 4: Disabled checkbox group
            _buildExampleSection(
              title: 'Example 4: Disabled State',
              child: CustomCheckboxGroup(
                options: const ['Option A', 'Option B', 'Option C'],
                selectedValues: example4Selected,
                onChanged: (values) {
                  setState(() => example4Selected = values);
                },
                groupLabel: 'Disabled Group',
                isDisabled: true,
              ),
              selectedValues: example4Selected,
            ),
            const SizedBox(height: 32),

            // Example 5: Horizontal layout
            _buildExampleSection(
              title: 'Example 5: Horizontal Layout',
              child: CustomCheckboxGroup(
                options: const ['Small', 'Medium', 'Large', 'XL'],
                selectedValues: example5Selected,
                onChanged: (values) {
                  setState(() => example5Selected = values);
                },
                groupLabel: 'Size',
                isHorizontal: true,
              ),
              selectedValues: example5Selected,
            ),
            const SizedBox(height: 32),

            // Example 6: Complex state management
            _buildExampleSection(
              title: 'Example 6: Complex State & Validation',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomCheckboxGroup(
                    options: const [
                      'React to user feedback',
                      'Improve performance',
                      'Fix bugs',
                      'Add new features',
                    ],
                    selectedValues: example6Selected,
                    onChanged: (values) {
                      setState(() {
                        example6Selected = values;
                        example6Status = 'Modified';
                      });
                    },
                    groupLabel: 'Development Priorities',
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            example6Selected = [
                              'React to user feedback',
                              'Fix bugs',
                            ];
                            example6Status = 'Submitted';
                          });
                        },
                        child: const Text('Submit'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            example6Selected = [];
                            example6Status = 'Cleared';
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                        ),
                        child: const Text('Clear'),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        'Status: $example6Status',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),
              selectedValues: example6Selected,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleSection({
    required String title,
    required Widget child,
    required List<String> selectedValues,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Mulish',
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              child,
              if (selectedValues.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Selected: ${selectedValues.join(", ")}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue[900],
                      fontFamily: 'Mulish',
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
