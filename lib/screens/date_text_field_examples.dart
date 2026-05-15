import 'package:flutter/material.dart';
import '../widgets/custom_date_text_field.dart';

/// Example usage screen for DateTextField component
///
/// Demonstrates various configurations and responsiveness:
/// 1. Simple date picker
/// 2. Past dates only
/// 3. Future dates only
/// 4. Start from today
/// 5. Different date formats
/// 6. Disabled state
/// 7. Responsive layout
/// 8. Multiple date pickers in form
class DateTextFieldExamples extends StatefulWidget {
  const DateTextFieldExamples({super.key});

  @override
  State<DateTextFieldExamples> createState() => _DateTextFieldExamplesState();
}

class _DateTextFieldExamplesState extends State<DateTextFieldExamples> {
  // Controllers for each example
  late TextEditingController example1Controller;
  late TextEditingController example2Controller;
  late TextEditingController example3Controller;
  late TextEditingController example4Controller;
  late TextEditingController example5Controller;
  late TextEditingController example6Controller;
  late TextEditingController example7StartController;
  late TextEditingController example7EndController;
  late TextEditingController example8Controller; // 18 years before
  late TextEditingController example9Controller; // 1 day before

  // To track selected dates
  DateTime? selectedDate1;
  DateTime? selectedDate2;
  DateTime? selectedDate3;
  DateTime? selectedDate4;
  DateTime? selectedDate5;
  DateTime? selectedDate6;
  DateTime? selectedDateStart;
  DateTime? selectedDateEnd;
  DateTime? selectedDate8;
  DateTime? selectedDate9;

  @override
  void initState() {
    super.initState();
    example1Controller = TextEditingController();
    example2Controller = TextEditingController();
    example3Controller = TextEditingController();
    example4Controller = TextEditingController();
    example5Controller = TextEditingController();
    example6Controller = TextEditingController();
    example7StartController = TextEditingController();
    example7EndController = TextEditingController();
    example8Controller = TextEditingController();
    example9Controller = TextEditingController();
  }

  @override
  void dispose() {
    example1Controller.dispose();
    example2Controller.dispose();
    example3Controller.dispose();
    example4Controller.dispose();
    example5Controller.dispose();
    example6Controller.dispose();
    example7StartController.dispose();
    example7EndController.dispose();
    example8Controller.dispose();
    example9Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final isTablet =
        MediaQuery.of(context).size.width >= 600 &&
        MediaQuery.of(context).size.width < 1200;

    return Scaffold(
      appBar: AppBar(title: const Text('DateTextField Examples'), elevation: 0),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 12 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Example 1: Simple date picker
            _buildExampleSection(
              title: 'Example 1: Simple Date Picker',
              child: CustomDateTextField(
                controller: example1Controller,
                onDateSelected: (date) {
                  setState(() => selectedDate1 = date);
                },
                labelText: 'Select Date',
                hintText: 'mm/dd/yyyy',
              ),
              selectedDate: selectedDate1,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Example 2: Past dates only
            _buildExampleSection(
              title: 'Example 2: Past Dates Only',
              child: CustomDateTextField(
                controller: example2Controller,
                onDateSelected: (date) {
                  setState(() => selectedDate2 = date);
                },
                labelText: 'Birth Date',
                hintText: 'dd/MM/yyyy',
                dateFormat: 'dd/MM/yyyy',
                allowPastDates: true,
                allowFutureDates: false,
              ),
              selectedDate: selectedDate2,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Example 3: Future dates only
            _buildExampleSection(
              title: 'Example 3: Future Dates Only',
              child: CustomDateTextField(
                controller: example3Controller,
                onDateSelected: (date) {
                  setState(() => selectedDate3 = date);
                },
                labelText: 'Appointment Date',
                hintText: 'yyyy-MM-dd',
                dateFormat: 'yyyy-MM-dd',
                allowPastDates: false,
                allowFutureDates: true,
              ),
              selectedDate: selectedDate3,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Example 4: Start from today
            _buildExampleSection(
              title: 'Example 4: Start from Today',
              child: CustomDateTextField(
                controller: example4Controller,
                onDateSelected: (date) {
                  setState(() => selectedDate4 = date);
                },
                labelText: 'Event Date',
                hintText: 'dd/MM/yyyy',
                dateFormat: 'dd/MM/yyyy',
                startFromToday: true,
              ),
              selectedDate: selectedDate4,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Example 5: Different date format (ISO format)
            _buildExampleSection(
              title: 'Example 5: ISO Date Format (yyyy-MM-dd)',
              child: CustomDateTextField(
                controller: example5Controller,
                onDateSelected: (date) {
                  setState(() => selectedDate5 = date);
                },
                labelText: 'ISO Format Date',
                hintText: 'yyyy-MM-dd',
                dateFormat: 'yyyy-MM-dd',
              ),
              selectedDate: selectedDate5,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Example 6: Disabled state
            _buildExampleSection(
              title: 'Example 6: Disabled State',
              child: CustomDateTextField(
                controller: example6Controller,
                onDateSelected: (date) {},
                labelText: 'Disabled Date Field',
                hintText: 'mm/dd/yyyy',
                isDisabled: true,
              ),
              selectedDate: selectedDate6,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Example 7: Responsive form layout (Date range picker)
            _buildExampleSection(
              title:
                  'Example 7: Responsive Date Range (${isMobile
                      ? 'Mobile'
                      : isTablet
                      ? 'Tablet'
                      : 'Desktop'})',
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // On mobile: stack vertically
                  // On tablet/desktop: two columns
                  if (isMobile) {
                    return Column(
                      children: [
                        CustomDateTextField(
                          controller: example7StartController,
                          onDateSelected: (date) {
                            setState(() => selectedDateStart = date);
                          },
                          labelText: 'Start Date',
                          hintText: 'mm/dd/yyyy',
                          allowFutureDates: false,
                        ),
                        SizedBox(height: 16),
                        CustomDateTextField(
                          controller: example7EndController,
                          onDateSelected: (date) {
                            setState(() => selectedDateEnd = date);
                          },
                          labelText: 'End Date',
                          hintText: 'mm/dd/yyyy',
                          allowFutureDates: false,
                        ),
                      ],
                    );
                  } else {
                    return Row(
                      children: [
                        Expanded(
                          child: CustomDateTextField(
                            controller: example7StartController,
                            onDateSelected: (date) {
                              setState(() => selectedDateStart = date);
                            },
                            labelText: 'Start Date',
                            hintText: 'mm/dd/yyyy',
                            allowFutureDates: false,
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: CustomDateTextField(
                            controller: example7EndController,
                            onDateSelected: (date) {
                              setState(() => selectedDateEnd = date);
                            },
                            labelText: 'End Date',
                            hintText: 'mm/dd/yyyy',
                            allowFutureDates: false,
                          ),
                        ),
                      ],
                    );
                  }
                },
              ),
              selectedDate: selectedDateStart,
              additionalInfo: selectedDateEnd != null
                  ? 'Start: ${selectedDateStart?.toString().split(' ')[0]}, End: ${selectedDateEnd?.toString().split(' ')[0]}'
                  : null,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Example 8: Age verification (18 years before today)
            _buildExampleSection(
              title: 'Example 8: Age Verification (18+ years old)',
              child: CustomDateTextField(
                controller: example8Controller,
                onDateSelected: (date) {
                  setState(() => selectedDate8 = date);
                },
                labelText: 'Date of Birth',
                hintText: 'dd/MM/yyyy',
                dateFormat: 'dd/MM/yyyy',
                yearsBeforeToday: 18,
              ),
              selectedDate: selectedDate8,
              additionalInfo: selectedDate8 != null
                  ? 'Age: ${DateTime.now().year - selectedDate8!.year} years'
                  : null,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Example 9: Previous day only (1 day before today)
            _buildExampleSection(
              title: 'Example 9: Previous Day Only (Exclude Today)',
              child: CustomDateTextField(
                controller: example9Controller,
                onDateSelected: (date) {
                  setState(() => selectedDate9 = date);
                },
                labelText: 'Previous Date',
                hintText: 'dd/MM/yyyy',
                dateFormat: 'dd/MM/yyyy',
                daysBeforeToday: 1,
              ),
              selectedDate: selectedDate9,
            ),
            SizedBox(height: isMobile ? 20 : 24),

            // Responsive info display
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
                    'Device Info:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: isMobile ? 12 : 14,
                      fontFamily: 'Mulish',
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Width: ${MediaQuery.of(context).size.width.toStringAsFixed(0)}px | Height: ${MediaQuery.of(context).size.height.toStringAsFixed(0)}px',
                    style: TextStyle(
                      fontSize: isMobile ? 11 : 12,
                      fontFamily: 'Mulish',
                      color: Colors.blue[900],
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Layout: ${isMobile
                        ? 'Mobile'
                        : isTablet
                        ? 'Tablet'
                        : 'Desktop'}',
                    style: TextStyle(
                      fontSize: isMobile ? 11 : 12,
                      fontFamily: 'Mulish',
                      color: Colors.blue[900],
                      fontWeight: FontWeight.w600,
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

  Widget _buildExampleSection({
    required String title,
    required Widget child,
    DateTime? selectedDate,
    String? additionalInfo,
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
              if (selectedDate != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Selected: ${selectedDate.toString().split(' ')[0]}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.green[900],
                      fontFamily: 'Mulish',
                    ),
                  ),
                ),
              ],
              if (additionalInfo != null) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    additionalInfo,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.green[900],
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
