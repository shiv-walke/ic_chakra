import 'package:flutter/material.dart';
import '../widgets/custom_text_button.dart';
import '../widgets/custom_progress_bar.dart';
import '../widgets/custom_text_area.dart';
import '../config/text_styles.dart';

/// Examples screen showing all 5 new ICICI Chakra UI components.
///
/// Demonstrates:
/// - Image Picker with single/multi selection
/// - File Picker with multi-file support
/// - Text Button in different states
/// - Progress Bar with determinate/indeterminate modes
/// - Text Area with validation
class NewComponentsExamplesScreen extends StatefulWidget {
  const NewComponentsExamplesScreen({super.key});

  @override
  State<NewComponentsExamplesScreen> createState() =>
      _NewComponentsExamplesScreenState();
}

class _NewComponentsExamplesScreenState
    extends State<NewComponentsExamplesScreen> {
  final TextEditingController _textAreaController = TextEditingController();
  double _progressValue = 0.0;
  bool _isLoadingButton = false;
  String? _textAreaError;

  @override
  void dispose() {
    _textAreaController.dispose();
    super.dispose();
  }

  void _incrementProgress() {
    if (_progressValue < 1.0) {
      setState(() {
        _progressValue = (_progressValue + 0.1).clamp(0.0, 1.0);
      });
    }
  }

  void _decrementProgress() {
    if (_progressValue > 0.0) {
      setState(() {
        _progressValue = (_progressValue - 0.1).clamp(0.0, 1.0);
      });
    }
  }

  void _handleTextAreaSubmit() {
    if (_textAreaController.text.isEmpty) {
      setState(() {
        _textAreaError = 'Please enter some text';
      });
    } else if (_textAreaController.text.length < 10) {
      setState(() {
        _textAreaError = 'Text must be at least 10 characters';
      });
    } else {
      setState(() {
        _textAreaError = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Text submitted: ${_textAreaController.text}')),
      );
    }
  }

  void _simulateButtonLoading() {
    setState(() {
      _isLoadingButton = true;
    });
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLoadingButton = false;
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Action completed!')));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF1F2937);

    return Scaffold(
      appBar: AppBar(title: const Text('New Components Examples')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text Button Examples
            _buildSectionHeader('Text Button', context),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                CustomTextButton(
                  label: 'Normal Button',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Normal button clicked')),
                    );
                  },
                ),
                CustomTextButton(
                  label: 'Loading State',
                  isLoading: _isLoadingButton,
                  onPressed: _isLoadingButton ? null : _simulateButtonLoading,
                ),
                CustomTextButton(label: 'Disabled', onPressed: null),
              ],
            ),
            const SizedBox(height: 32),

            // Progress Bar Examples
            _buildSectionHeader('Progress Bar', context),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Determinate Progress',
                  style: AppTextStyles.formLabel.copyWith(color: textColor),
                ),
                const SizedBox(height: 12),
                CustomProgressBar(value: _progressValue, showPercentage: true),
                const SizedBox(height: 16),
                Row(
                  children: [
                    CustomTextButton(
                      label: 'Decrease',
                      onPressed: _decrementProgress,
                    ),
                    const SizedBox(width: 12),
                    CustomTextButton(
                      label: 'Increase',
                      onPressed: _incrementProgress,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  'Indeterminate Progress',
                  style: AppTextStyles.formLabel.copyWith(color: textColor),
                ),
                const SizedBox(height: 12),
                const CustomProgressBar(value: null),
              ],
            ),
            const SizedBox(height: 32),

            // Text Area Examples
            _buildSectionHeader('Text Area', context),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextArea(
                  controller: _textAreaController,
                  labelText: 'Comments',
                  hintText: 'Enter your comments here...',
                  maxLength: 500,
                  minLines: 4,
                  maxLines: 8,
                  errorText: _textAreaError,
                  onChanged: (value) {
                    if (_textAreaError != null) {
                      setState(() {
                        _textAreaError = null;
                      });
                    }
                  },
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: CustomTextButton(
                    label: 'Submit Comments',
                    onPressed: _handleTextAreaSubmit,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF1F2937);

    return Text(
      title,
      style: AppTextStyles.formLabel.copyWith(color: textColor),
    );
  }
}
