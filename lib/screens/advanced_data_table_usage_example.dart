import 'dart:convert';
import 'package:flutter/material.dart';
import '../widgets/advanced_data_table.dart';

/// Comprehensive usage example showing all features of AdvancedDataTable
///
/// This file demonstrates:
/// - JSON data structure
/// - All callback handlers
/// - State management
/// - FlutterFlow integration patterns
class AdvancedDataTableUsageExample extends StatefulWidget {
  const AdvancedDataTableUsageExample({super.key});

  @override
  State<AdvancedDataTableUsageExample> createState() =>
      _AdvancedDataTableUsageExampleState();
}

class _AdvancedDataTableUsageExampleState
    extends State<AdvancedDataTableUsageExample> {
  // State variables
  int _currentPage = 1;
  Set<int> _selectedIds = {};
  String _lastAction = 'No action yet';
  List<Map<String, dynamic>> _allData = [];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  // Simulate loading data (could be from API)
  void _loadInitialData() {
    _allData = List.generate(50, (index) {
      final id = index + 1;
      return {
        'id': id,
        'employeeId': 'EMP-${id.toString().padLeft(4, '0')}',
        'name': 'Employee $id',
        'department': ['Engineering', 'Sales', 'Marketing', 'HR'][id % 4],
        'email': 'employee$id@company.com',
        'phone': '+91 ${9000000000 + id}',
        'salary': 50000 + (id * 1000),
        'joinDate': '2024-${(id % 12 + 1).toString().padLeft(2, '0')}-01',
        'status': id % 7 == 0 ? 'On Leave' : 'Active',
        // Row flags for special handling
        'disableCheckbox': id == 5, // Employee 5 cannot be selected
        'disableEdit': id == 10, // Employee 10 cannot be edited
        'nonClickable': id == 15, // Employee 15 row is not clickable
      };
    });
  }

  // Generate headers JSON
  String get _headersJson => jsonEncode([
    {
      'key': 'employeeId',
      'label': 'Employee ID',
      'width': 120,
      'sortable': true,
      'align': 'left',
    },
    {
      'key': 'name',
      'label': 'Full Name',
      'width': 200,
      'sortable': true,
      'align': 'left',
      'clickable': true, // Name is clickable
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
      'label': 'Email Address',
      'width': 250,
      'sortable': false,
      'align': 'left',
      'clickable': true, // Email is clickable
    },
    {
      'key': 'phone',
      'label': 'Phone',
      'width': 150,
      'sortable': false,
      'align': 'left',
    },
    {
      'key': 'salary',
      'label': 'Salary (₹)',
      'width': 120,
      'sortable': true,
      'align': 'right',
    },
    {
      'key': 'joinDate',
      'label': 'Join Date',
      'width': 120,
      'sortable': true,
      'align': 'center',
    },
    {
      'key': 'status',
      'label': 'Status',
      'width': 100,
      'sortable': true,
      'align': 'center',
    },
  ]);

  // Generate data JSON for current page
  String _getPageDataJson() {
    const rowsPerPage = 10;
    final startIndex = (_currentPage - 1) * rowsPerPage;
    final endIndex = startIndex + rowsPerPage;
    final pageData = _allData.sublist(
      startIndex,
      endIndex > _allData.length ? _allData.length : endIndex,
    );

    return jsonEncode({'rows': pageData});
  }

  // Calculate total pages
  int get _totalPages {
    const rowsPerPage = 10;
    return (_allData.length / rowsPerPage).ceil();
  }

  // Handle cell click
  Future<void> _handleCellClick(int id, String column, dynamic cellData) async {
    setState(() {
      if (column == 'edit') {
        _lastAction = 'Edit button clicked for Employee ID: $id';
        // In real app: Navigate to edit page or show dialog
        _showEditDialog(id);
      } else if (column == 'name') {
        _lastAction = 'Employee name clicked: $cellData';
        // In real app: Show employee profile
        _showEmployeeProfile(id);
      } else if (column == 'email') {
        _lastAction = 'Email clicked: $cellData';
        // In real app: Open email client or copy to clipboard
        _handleEmailClick(cellData);
      } else {
        _lastAction = 'Cell clicked - Column: $column, Data: $cellData';
      }
    });
  }

  // Handle selection change
  Future<void> _handleSelectionChanged(String selectedJson) async {
    final selected = jsonDecode(selectedJson) as List;

    setState(() {
      _selectedIds = selected.map((row) => row['id'] as int).toSet();
      _lastAction =
          'Selected ${_selectedIds.length} employees: ${selected.map((r) => r['name']).join(', ')}';
    });

    // In real app: Enable bulk action buttons, update UI, etc.
    if (_selectedIds.isNotEmpty) {
      _showBulkActionOptions();
    }
  }

  // Handle page change
  Future<void> _handlePageChange(int pageIndex) async {
    setState(() {
      _currentPage = pageIndex;
      _lastAction = 'Page changed to: $pageIndex';
    });

    // In real app: Fetch data from API
    // await _fetchDataForPage(pageIndex);
  }

  // Handle data change
  Future<void> _handleDataChanged(String updatedJson) async {
    final updatedData = jsonDecode(updatedJson);

    setState(() {
      _lastAction = 'Data updated: ${updatedData.length} rows';
    });

    // In real app: Save changes to backend
    // await _saveDataToBackend(updatedData);
  }

  // Example: Show edit dialog
  void _showEditDialog(int id) {
    final employee = _allData.firstWhere((e) => e['id'] == id);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit ${employee['name']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Employee ID: ${employee['employeeId']}'),
            Text('Department: ${employee['department']}'),
            Text('Salary: ₹${employee['salary']}'),
            const SizedBox(height: 16),
            const Text('Edit form would go here...'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Save changes
              Navigator.pop(context);
              setState(() {
                _lastAction = 'Employee ${employee['name']} updated';
              });
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // Example: Show employee profile
  void _showEmployeeProfile(int id) {
    final employee = _allData.firstWhere((e) => e['id'] == id);

    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              employee['name'],
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildProfileRow('Employee ID', employee['employeeId']),
            _buildProfileRow('Department', employee['department']),
            _buildProfileRow('Email', employee['email']),
            _buildProfileRow('Phone', employee['phone']),
            _buildProfileRow('Salary', '₹${employee['salary']}'),
            _buildProfileRow('Join Date', employee['joinDate']),
            _buildProfileRow('Status', employee['status']),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  // Example: Handle email click
  void _handleEmailClick(String email) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Email Actions'),
        content: Text('Email: $email'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Copy to clipboard
              setState(() {
                _lastAction = 'Email copied to clipboard: $email';
              });
            },
            child: const Text('Copy'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Open email client
              setState(() {
                _lastAction = 'Opening email client for: $email';
              });
            },
            child: const Text('Send Email'),
          ),
        ],
      ),
    );
  }

  // Example: Show bulk action options
  void _showBulkActionOptions() {
    // In real app: Show action bar or enable bulk buttons
    debugPrint('Bulk actions available for ${_selectedIds.length} employees');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Data Table - Full Example'),
        backgroundColor: Colors.blue.shade700,
        actions: [
          // Show bulk actions when items are selected
          if (_selectedIds.isNotEmpty)
            IconButton(
              icon: Badge(
                label: Text('${_selectedIds.length}'),
                child: const Icon(Icons.checklist),
              ),
              onPressed: _showBulkActionsDialog,
              tooltip: 'Bulk Actions',
            ),
        ],
      ),
      body: Column(
        children: [
          // Action feedback banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Row(
              children: [
                Icon(Icons.info_outline, color: Colors.blue.shade700),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Last Action:',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _lastAction,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blue.shade900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Info cards
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    'Total Employees',
                    '${_allData.length}',
                    Icons.people,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    'Current Page',
                    '$_currentPage / $_totalPages',
                    Icons.pages,
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    'Selected',
                    '${_selectedIds.length}',
                    Icons.check_circle,
                    Colors.orange,
                  ),
                ),
              ],
            ),
          ),

          // Data Table
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AdvancedDataTable(
                width: double.infinity,
                jsonData: _getPageDataJson(),
                jsonHeadings: _headersJson,
                tableLabel: 'Employee Management System',
                rowsPerPage: 10,
                totalPages: _totalPages,
                showCheckbox: true,
                showEditAction: true,
                onCellClick: _handleCellClick,
                onSelectionChanged: _handleSelectionChanged,
                onPageChange: _handlePageChange,
                onDataChanged: _handleDataChanged,
              ),
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddEmployeeDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add Employee'),
      ),
    );
  }

  Widget _buildInfoCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(fontSize: 12, color: color.withOpacity(0.8)),
          ),
        ],
      ),
    );
  }

  void _showBulkActionsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Bulk Actions (${_selectedIds.length} selected)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Send Email to Selected'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _lastAction =
                      'Sending email to ${_selectedIds.length} employees';
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.file_download),
              title: const Text('Export Selected'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _lastAction = 'Exporting ${_selectedIds.length} employees';
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete),
              title: const Text('Delete Selected'),
              onTap: () {
                Navigator.pop(context);
                _confirmBulkDelete();
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _confirmBulkDelete() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Delete'),
        content: Text(
          'Are you sure you want to delete ${_selectedIds.length} employees?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _allData.removeWhere((e) => _selectedIds.contains(e['id']));
                _lastAction = 'Deleted ${_selectedIds.length} employees';
                _selectedIds.clear();
              });
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showAddEmployeeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Employee'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Employee form would go here...'),
            SizedBox(height: 16),
            Text('This is just a demo showing integration patterns.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                final newId = _allData.length + 1;
                _allData.add({
                  'id': newId,
                  'employeeId': 'EMP-${newId.toString().padLeft(4, '0')}',
                  'name': 'New Employee',
                  'department': 'Engineering',
                  'email': 'new$newId@company.com',
                  'phone': '+91 9999999999',
                  'salary': 60000,
                  'joinDate': '2025-01-01',
                  'status': 'Active',
                });
                _lastAction = 'New employee added';
              });
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
