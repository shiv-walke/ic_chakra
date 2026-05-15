import 'dart:convert';
import 'package:flutter/material.dart';
import '../widgets/advanced_data_table.dart';

/// Examples demonstrating the Advanced Data Table component
///
/// Shows various configurations:
/// - Basic table with sorting
/// - Table with checkbox selection
/// - Table with edit actions
/// - Table with pagination
/// - Disabled rows/cells
/// - Clickable cells
class DataTableExamplesScreen extends StatefulWidget {
  const DataTableExamplesScreen({super.key});

  @override
  State<DataTableExamplesScreen> createState() =>
      _DataTableExamplesScreenState();
}

class _DataTableExamplesScreenState extends State<DataTableExamplesScreen> {
  String _lastAction = 'No action yet';

  // Example 1: Basic employee table with sorting
  String get _employeeHeaders => jsonEncode([
    {
      'key': 'id',
      'label': 'ID',
      'width': 80,
      'sortable': true,
      'align': 'center',
    },
    {
      'key': 'name',
      'label': 'Employee Name',
      'width': 200,
      'sortable': true,
      'align': 'left',
      'clickable': true,
    },
    {
      'key': 'department',
      'label': 'Department',
      'width': 150,
      'sortable': true,
      'align': 'left',
    },
    {
      'key': 'email',
      'label': 'Email',
      'width': 220,
      'sortable': false,
      'align': 'left',
      'clickable': true,
    },
    {
      'key': 'salary',
      'label': 'Salary',
      'width': 120,
      'sortable': true,
      'align': 'right',
    },
    {
      'key': 'status',
      'label': 'Status',
      'width': 100,
      'sortable': true,
      'align': 'center',
    },
  ]);

  String get _employeeData => jsonEncode({
    'headers': jsonDecode(_employeeHeaders),
    'rows': [
      {
        'id': 1,
        'name': 'Rajesh Kumar',
        'department': 'Engineering',
        'email': 'rajesh.kumar@company.com',
        'salary': 85000,
        'status': 'Active',
      },
      {
        'id': 2,
        'name': 'Priya Sharma',
        'department': 'Marketing',
        'email': 'priya.sharma@company.com',
        'salary': 72000,
        'status': 'Active',
      },
      {
        'id': 3,
        'name': 'Amit Patel',
        'department': 'Sales',
        'email': 'amit.patel@company.com',
        'salary': 68000,
        'status': 'Active',
        'disableCheckbox': true, // This row cannot be selected
      },
      {
        'id': 4,
        'name': 'Sneha Reddy',
        'department': 'HR',
        'email': 'sneha.reddy@company.com',
        'salary': 65000,
        'status': 'On Leave',
      },
      {
        'id': 5,
        'name': 'Vikram Singh',
        'department': 'Engineering',
        'email': 'vikram.singh@company.com',
        'salary': 92000,
        'status': 'Active',
      },
      {
        'id': 6,
        'name': 'Anita Desai',
        'department': 'Finance',
        'email': 'anita.desai@company.com',
        'salary': 78000,
        'status': 'Active',
        'disableEdit': true, // This row cannot be edited
      },
      {
        'id': 7,
        'name': 'Rahul Mehta',
        'department': 'Operations',
        'email': 'rahul.mehta@company.com',
        'salary': 71000,
        'status': 'Active',
      },
      {
        'id': 8,
        'name': 'Kavita Joshi',
        'department': 'Engineering',
        'email': 'kavita.joshi@company.com',
        'salary': 88000,
        'status': 'Active',
      },
      {
        'id': 9,
        'name': 'Arjun Nair',
        'department': 'Marketing',
        'email': 'arjun.nair@company.com',
        'salary': 69000,
        'status': 'Inactive',
        'nonClickable': true, // This row is not clickable
      },
      {
        'id': 10,
        'name': 'Deepa Iyer',
        'department': 'Sales',
        'email': 'deepa.iyer@company.com',
        'salary': 73000,
        'status': 'Active',
      },
      {
        'id': 11,
        'name': 'Sanjay Gupta',
        'department': 'Engineering',
        'email': 'sanjay.gupta@company.com',
        'salary': 95000,
        'status': 'Active',
      },
      {
        'id': 12,
        'name': 'Meera Shah',
        'department': 'HR',
        'email': 'meera.shah@company.com',
        'salary': 67000,
        'status': 'Active',
      },
    ],
  });

  // Example 2: Products table with pagination
  String get _productsHeaders => jsonEncode([
    {
      'key': 'productId',
      'label': 'Product ID',
      'width': 100,
      'sortable': true,
      'align': 'left',
    },
    {
      'key': 'productName',
      'label': 'Product Name',
      'width': 250,
      'sortable': true,
      'align': 'left',
      'clickable': true,
    },
    {
      'key': 'category',
      'label': 'Category',
      'width': 150,
      'sortable': true,
      'align': 'left',
    },
    {
      'key': 'price',
      'label': 'Price (₹)',
      'width': 120,
      'sortable': true,
      'align': 'right',
    },
    {
      'key': 'stock',
      'label': 'Stock',
      'width': 100,
      'sortable': true,
      'align': 'center',
    },
    {
      'key': 'supplier',
      'label': 'Supplier',
      'width': 180,
      'sortable': false,
      'align': 'left',
    },
  ]);

  String get _productsData => jsonEncode({
    'headers': jsonDecode(_productsHeaders),
    'rows': List.generate(25, (index) {
      final id = index + 1;
      return {
        'id': id,
        'productId': 'PRD-${id.toString().padLeft(4, '0')}',
        'productName': 'Product $id',
        'category': ['Electronics', 'Clothing', 'Food', 'Books'][id % 4],
        'price': (500 + (id * 100)).toDouble(),
        'stock': (10 + (id * 5)),
        'supplier': 'Supplier ${(id % 5) + 1}',
      };
    }),
  });

  // Example 3: Simple table without pagination
  String get _simpleHeaders => jsonEncode([
    {
      'key': 'sno',
      'label': 'S.No',
      'width': 80,
      'sortable': false,
      'align': 'center',
    },
    {
      'key': 'task',
      'label': 'Task',
      'width': 300,
      'sortable': true,
      'align': 'left',
    },
    {
      'key': 'priority',
      'label': 'Priority',
      'width': 120,
      'sortable': true,
      'align': 'center',
    },
    {
      'key': 'dueDate',
      'label': 'Due Date',
      'width': 150,
      'sortable': true,
      'align': 'center',
    },
  ]);

  String get _simpleData => jsonEncode({
    'headers': jsonDecode(_simpleHeaders),
    'rows': [
      {
        'id': 1,
        'sno': 1,
        'task': 'Complete project documentation',
        'priority': 'High',
        'dueDate': '2025-01-15',
      },
      {
        'id': 2,
        'sno': 2,
        'task': 'Review code submissions',
        'priority': 'Medium',
        'dueDate': '2025-01-20',
      },
      {
        'id': 3,
        'sno': 3,
        'task': 'Update team calendar',
        'priority': 'Low',
        'dueDate': '2025-01-25',
      },
      {
        'id': 4,
        'sno': 4,
        'task': 'Prepare presentation',
        'priority': 'High',
        'dueDate': '2025-01-18',
      },
      {
        'id': 5,
        'sno': 5,
        'task': 'Client meeting follow-up',
        'priority': 'Medium',
        'dueDate': '2025-01-22',
      },
    ],
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Data Table Examples'),
        backgroundColor: Colors.blue.shade700,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Action feedback display
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue.shade700),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Last Action: $_lastAction',
                      style: TextStyle(color: Colors.blue.shade900),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Example 1: Employee Table with Checkboxes and Edit Actions
            _buildSectionTitle('Example 1: Employee Table'),
            _buildDescription(
              'Features: Checkbox selection, Edit actions, Sorting, '
              'Disabled rows (ID 3 - checkbox disabled, ID 6 - edit disabled, ID 9 - non-clickable)',
            ),
            const SizedBox(height: 12),
            AdvancedDataTable(
              width: double.infinity,
              height: 500,
              jsonData: _employeeData,
              jsonHeadings: _employeeHeaders,
              tableLabel: 'Employee Management',
              rowsPerPage: 5,
              totalPages: 3,
              showCheckbox: true,
              showEditAction: true,
              onCellClick: (id, column, cellData) async {
                setState(() {
                  if (column == 'edit') {
                    _lastAction = 'Edit clicked for row ID: $id';
                  } else {
                    _lastAction =
                        'Cell clicked - ID: $id, Column: $column, Data: $cellData';
                  }
                });
              },
              onSelectionChanged: (selectedJson) async {
                final selected = jsonDecode(selectedJson) as List;
                setState(() {
                  _lastAction =
                      'Selected ${selected.length} rows: ${selected.map((r) => r['name']).join(', ')}';
                });
              },
              onPageChange: (pageIndex) async {
                setState(() {
                  _lastAction = 'Page changed to: $pageIndex';
                });
              },
            ),

            const SizedBox(height: 40),

            // Example 2: Products Table with Pagination
            _buildSectionTitle('Example 2: Products Table with Pagination'),
            _buildDescription(
              'Features: 25 products, 10 rows per page, Pagination controls, '
              'Clickable product names, Sorting on multiple columns',
            ),
            const SizedBox(height: 12),
            AdvancedDataTable(
              width: double.infinity,
              height: 550,
              jsonData: _productsData,
              jsonHeadings: _productsHeaders,
              tableLabel: 'Product Inventory',
              rowsPerPage: 10,
              totalPages: 3,
              showCheckbox: true,
              showEditAction: true,
              onCellClick: (id, column, cellData) async {
                setState(() {
                  _lastAction =
                      'Product clicked - Column: $column, Data: $cellData';
                });
              },
              onSelectionChanged: (selectedJson) async {
                final selected = jsonDecode(selectedJson) as List;
                setState(() {
                  _lastAction = 'Selected ${selected.length} products';
                });
              },
              onPageChange: (pageIndex) async {
                setState(() {
                  _lastAction = 'Products page: $pageIndex';
                });
              },
            ),

            const SizedBox(height: 40),

            // Example 3: Simple Table without Pagination
            _buildSectionTitle('Example 3: Simple Tasks Table'),
            _buildDescription(
              'Features: No pagination (totalPages = 1), No checkboxes, '
              'No edit actions, Basic sorting',
            ),
            const SizedBox(height: 12),
            AdvancedDataTable(
              width: double.infinity,
              height: 400,
              jsonData: _simpleData,
              jsonHeadings: _simpleHeaders,
              tableLabel: 'Task List',
              rowsPerPage: 10,
              totalPages: 1, // Pagination hidden
              showCheckbox: false,
              showEditAction: false,
              onCellClick: (id, column, cellData) async {
                setState(() {
                  _lastAction = 'Task clicked - $cellData';
                });
              },
            ),

            const SizedBox(height: 40),

            // Example 4: Minimal Configuration
            _buildSectionTitle('Example 4: Minimal Table'),
            _buildDescription(
              'Minimal configuration with just data and headings',
            ),
            const SizedBox(height: 12),
            AdvancedDataTable(
              jsonData: jsonEncode({
                'rows': [
                  {'id': 1, 'name': 'Item A', 'value': 100},
                  {'id': 2, 'name': 'Item B', 'value': 200},
                  {'id': 3, 'name': 'Item C', 'value': 300},
                ],
              }),
              jsonHeadings: jsonEncode([
                {'key': 'name', 'label': 'Name', 'width': 200},
                {
                  'key': 'value',
                  'label': 'Value',
                  'width': 150,
                  'align': 'right',
                },
              ]),
              tableLabel: 'Simple Data',
              height: 300,
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildDescription(String description) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        description,
        style: TextStyle(
          fontSize: 14,
          color: Colors.grey.shade700,
          height: 1.5,
        ),
      ),
    );
  }
}
