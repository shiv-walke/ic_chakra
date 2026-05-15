import 'package:flutter/material.dart';
import '../widgets/custom_date_range_picker.dart';

/// Example usage screen for CustomDateRangePicker component
///
/// Demonstrates various configurations and validation handling:
/// 1. Simple date range picker
/// 2. Date range with custom labels
/// 3. Date range with form submission
/// 4. Responsive layout examples
class DateRangePickerExamples extends StatefulWidget {
  const DateRangePickerExamples({super.key});

  @override
  State<DateRangePickerExamples> createState() =>
      _DateRangePickerExamplesState();
}

class _DateRangePickerExamplesState extends State<DateRangePickerExamples> {
  // Example 1: Simple date range
  late TextEditingController example1FromController;
  late TextEditingController example1ToController;
  bool example1IsValid = false;

  // Example 2: Custom labels
  late TextEditingController example2FromController;
  late TextEditingController example2ToController;
  bool example2IsValid = false;

  // Example 3: Form with submission
  late TextEditingController example3FromController;
  late TextEditingController example3ToController;
  bool example3IsValid = false;
  String example3Feedback = '';

  // Example 4: Responsive demo
  late TextEditingController example4FromController;
  late TextEditingController example4ToController;
  bool example4IsValid = false;

  @override
  void initState() {
    super.initState();
    example1FromController = TextEditingController();
    example1ToController = TextEditingController();
    example2FromController = TextEditingController();
    example2ToController = TextEditingController();
    example3FromController = TextEditingController();
    example3ToController = TextEditingController();
    example4FromController = TextEditingController();
    example4ToController = TextEditingController();
  }

  @override
  void dispose() {
    example1FromController.dispose();
    example1ToController.dispose();
    example2FromController.dispose();
    example2ToController.dispose();
    example3FromController.dispose();
    example3ToController.dispose();
    example4FromController.dispose();
    example4ToController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final isTablet =
        MediaQuery.of(context).size.width >= 600 &&
        MediaQuery.of(context).size.width < 1200;

    return Scaffold(
      appBar: AppBar(
        title: const Text('DateRangePicker Examples'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 12 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Example 1: Simple date range picker
            _buildExampleSection(
              title: 'Example 1: Simple Date Range Picker',
              child: CustomDateRangePicker(
                fromDateController: example1FromController,
                toDateController: example1ToController,
                onValidationChanged: (isValid) {
                  setState(() => example1IsValid = isValid);
                },
              ),
              isValid: example1IsValid,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Example 2: Date range with custom labels
            _buildExampleSection(
              title: 'Example 2: Custom Labels & Hints',
              child: CustomDateRangePicker(
                fromDateController: example2FromController,
                toDateController: example2ToController,
                fromLabel: 'Project Start Date',
                toLabel: 'Project End Date',
                fromHint: 'When does it start?',
                toHint: 'When does it end?',
                dateFormat: 'dd/MM/yyyy',
                onValidationChanged: (isValid) {
                  setState(() => example2IsValid = isValid);
                },
              ),
              isValid: example2IsValid,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Example 3: Form with submission validation
            _buildExampleSection(
              title: 'Example 3: Form with Submission',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomDateRangePicker(
                    fromDateController: example3FromController,
                    toDateController: example3ToController,
                    fromLabel: 'Booking From',
                    toLabel: 'Booking To',
                    dateFormat: 'yyyy-MM-dd',
                    onValidationChanged: (isValid) {
                      setState(() => example3IsValid = isValid);
                    },
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: example3IsValid ? () => _submitForm() : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: example3IsValid
                            ? Colors.blue
                            : Colors.grey,
                      ),
                      child: const Text('Submit Booking'),
                    ),
                  ),
                  if (example3Feedback.isNotEmpty) ...[
                    SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.green),
                      ),
                      child: Text(
                        example3Feedback,
                        style: TextStyle(
                          color: Colors.green[900],
                          fontFamily: 'Mulish',
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              isValid: example3IsValid,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Example 4: Responsive layout demo
            _buildExampleSection(
              title:
                  'Example 4: Responsive Layout (${isMobile
                      ? 'Mobile'
                      : isTablet
                      ? 'Tablet'
                      : 'Desktop'})',
              child: CustomDateRangePicker(
                fromDateController: example4FromController,
                toDateController: example4ToController,
                fromLabel: 'Start Date',
                toLabel: 'End Date',
                dateFormat: 'dd/MM/yyyy',
                onValidationChanged: (isValid) {
                  setState(() => example4IsValid = isValid);
                },
              ),
              isValid: example4IsValid,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Device and validation info
            Container(
              padding: EdgeInsets.all(isMobile ? 12 : 14),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[300]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Component Info:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: isMobile ? 12 : 14,
                      fontFamily: 'Mulish',
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Device: ${isMobile
                        ? 'Mobile'
                        : isTablet
                        ? 'Tablet'
                        : 'Desktop'} (${MediaQuery.of(context).size.width.toStringAsFixed(0)}px)',
                    style: TextStyle(
                      fontSize: isMobile ? 11 : 12,
                      fontFamily: 'Mulish',
                      color: Colors.blue[900],
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Validation Features:',
                    style: TextStyle(
                      fontSize: isMobile ? 11 : 12,
                      fontFamily: 'Mulish',
                      fontWeight: FontWeight.w600,
                      color: Colors.blue[900],
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '✓ Both dates required (empty field validation)',
                    style: TextStyle(
                      fontSize: isMobile ? 10 : 11,
                      fontFamily: 'Mulish',
                      color: Colors.blue[900],
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '✓ From date <= To date (range validation)',
                    style: TextStyle(
                      fontSize: isMobile ? 10 : 11,
                      fontFamily: 'Mulish',
                      color: Colors.blue[900],
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '✓ Real-time validation callbacks (boolean)',
                    style: TextStyle(
                      fontSize: isMobile ? 10 : 11,
                      fontFamily: 'Mulish',
                      color: Colors.blue[900],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _submitForm() {
    final fromDate = example3FromController.text;
    final toDate = example3ToController.text;

    setState(() {
      example3Feedback = 'Booking created: From $fromDate to $toDate ✓';
    });

    // Clear feedback after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => example3Feedback = '');
      }
    });
  }

  Widget _buildExampleSection({
    required String title,
    required Widget child,
    required bool isValid,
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
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: isValid ? Colors.green[50] : Colors.orange[50],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    Icon(
                      isValid
                          ? Icons.check_circle_outlined
                          : Icons.info_outlined,
                      size: 16,
                      color: isValid ? Colors.green : Colors.orange,
                    ),
                    SizedBox(width: 8),
                    Text(
                      isValid
                          ? 'Valid: Date range is correct'
                          : 'Invalid: Please select a valid date range',
                      style: TextStyle(
                        fontSize: 12,
                        color: isValid ? Colors.green[900] : Colors.orange[900],
                        fontFamily: 'Mulish',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
