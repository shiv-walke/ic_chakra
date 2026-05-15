import 'package:flutter/material.dart';
import '../widgets/custom_elevated_button.dart';

/// Example usage screen for CustomElevatedButton component
///
/// Demonstrates various configurations:
/// 1. Simple button
/// 2. Button with leading icon
/// 3. Button with trailing icon
/// 4. Full-width button
/// 5. Loading state button
/// 6. Disabled button
/// 7. Button group
class ElevatedButtonExamples extends StatefulWidget {
  const ElevatedButtonExamples({super.key});

  @override
  State<ElevatedButtonExamples> createState() => _ElevatedButtonExamplesState();
}

class _ElevatedButtonExamplesState extends State<ElevatedButtonExamples> {
  bool _isLoadingExample5 = false;
  String _feedback = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Elevated Button Examples'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Example 1: Simple button
            _buildExampleSection(
              title: 'Example 1: Simple Button',
              child: CustomElevatedButton(
                label: 'Click Me',
                onPressed: () => _showFeedback('Simple button clicked!'),
              ),
            ),
            const SizedBox(height: 24),

            // Example 2: Button with leading icon
            _buildExampleSection(
              title: 'Example 2: Button with Leading Icon',
              child: CustomElevatedButton(
                label: 'Add Item',
                leadingIcon: const Icon(Icons.add),
                onPressed: () => _showFeedback('Add button clicked!'),
              ),
            ),
            const SizedBox(height: 24),

            // Example 3: Button with trailing icon
            _buildExampleSection(
              title: 'Example 3: Button with Trailing Icon',
              child: CustomElevatedButton(
                label: 'Save',
                trailingIcon: const Icon(Icons.check),
                onPressed: () => _showFeedback('Save button clicked!'),
              ),
            ),
            const SizedBox(height: 24),

            // Example 4: Full-width button
            _buildExampleSection(
              title: 'Example 4: Full-Width Button',
              child: CustomElevatedButton(
                label: 'Submit Form',
                isFullWidth: true,
                onPressed: () => _showFeedback('Form submitted!'),
              ),
            ),
            const SizedBox(height: 24),

            // Example 5: Loading state button
            _buildExampleSection(
              title: 'Example 5: Loading State',
              child: CustomElevatedButton(
                label: _isLoadingExample5 ? 'Processing' : 'Start Process',
                isLoading: _isLoadingExample5,
                isFullWidth: true,
                onPressed: _isLoadingExample5
                    ? null
                    : () => _simulateAsyncOperation(),
              ),
            ),
            const SizedBox(height: 24),

            // Example 6: Disabled button
            _buildExampleSection(
              title: 'Example 6: Disabled Button',
              child: CustomElevatedButton(
                label: 'Disabled',
                isDisabled: true,
                onPressed: () {},
              ),
            ),
            const SizedBox(height: 24),

            // Example 7: Button group
            _buildExampleSection(
              title: 'Example 7: Button Group',
              child: Column(
                children: [
                  CustomElevatedButton(
                    label: 'Accept',
                    isFullWidth: true,
                    leadingIcon: const Icon(Icons.check_circle),
                    onPressed: () => _showFeedback('Accepted!'),
                  ),
                  const SizedBox(height: 12),
                  CustomElevatedButton(
                    label: 'Reject',
                    isFullWidth: true,
                    leadingIcon: const Icon(Icons.cancel),
                    onPressed: () => _showFeedback('Rejected!'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Example 8: Button with both icons
            _buildExampleSection(
              title: 'Example 8: Button with Both Icons',
              child: CustomElevatedButton(
                label: 'Action',
                leadingIcon: const Icon(Icons.play_arrow),
                trailingIcon: const Icon(Icons.arrow_forward),
                onPressed: () => _showFeedback('Action executed!'),
              ),
            ),
            const SizedBox(height: 24),

            // Feedback display
            if (_feedback.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue[300]!),
                ),
                child: Text(
                  _feedback,
                  style: TextStyle(
                    color: Colors.blue[900],
                    fontFamily: 'Mulish',
                    fontSize: 14,
                  ),
                ),
              ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleSection({required String title, required Widget child}) {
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
          child: child,
        ),
      ],
    );
  }

  void _showFeedback(String message) {
    setState(() => _feedback = message);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _feedback = '');
      }
    });
  }

  Future<void> _simulateAsyncOperation() async {
    setState(() => _isLoadingExample5 = true);
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      setState(() => _isLoadingExample5 = false);
      _showFeedback('Process completed successfully!');
    }
  }
}
