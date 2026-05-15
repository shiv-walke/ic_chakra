# Advanced Data Table Component - Complete Guide

## Overview

The `AdvancedDataTable` is a production-ready, fully dynamic Flutter data table component with advanced features including JSON-based configuration, checkbox selection, sticky action columns, pagination, and more.

## Features

✅ **Dynamic Headers & Rows** - Configure via JSON  
✅ **Checkbox Selection** - Multi-select with select-all  
✅ **Sticky Action Column** - Right-aligned edit actions  
✅ **Pagination** - Conditional visibility based on page count  
✅ **Cell Click Handling** - Individual cell interactions  
✅ **Sorting** - Column-level sort configuration  
✅ **Row-level Flags** - Disable checkboxes, edits, or clicks per row  
✅ **Responsive** - Works on mobile, tablet, and web  
✅ **Synced Scrolling** - Header syncs with body scroll  
✅ **FlutterFlow Compatible** - No enums, no async in build()

---

## Installation

Add the component to your project:

```dart
import 'package:your_app/widgets/advanced_data_table.dart';
```

---

## Basic Usage

### Minimal Example

```dart
AdvancedDataTable(
  jsonData: jsonEncode({
    'rows': [
      {'id': 1, 'name': 'John Doe', 'email': 'john@example.com'},
      {'id': 2, 'name': 'Jane Smith', 'email': 'jane@example.com'},
    ],
  }),
  jsonHeadings: jsonEncode([
    {'key': 'name', 'label': 'Name', 'width': 200},
    {'key': 'email', 'label': 'Email', 'width': 250},
  ]),
  tableLabel: 'Users',
  height: 400,
)
```

---

## API Reference

### Required Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `jsonData` | `String` | JSON string containing table rows |
| `jsonHeadings` | `String` | JSON string defining column headers |
| `tableLabel` | `String` | Title displayed at top of table |

### Optional Parameters

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `width` | `double?` | `null` | Table container width |
| `height` | `double?` | `null` | Table container height |
| `rowsPerPage` | `int` | `10` | Number of rows per page |
| `totalPages` | `int` | `1` | Total pages (pagination hidden if ≤ 1) |
| `showCheckbox` | `bool` | `false` | Show checkbox selection column |
| `showEditAction` | `bool` | `false` | Show sticky edit action column |

### Callbacks

| Callback | Signature | Description |
|----------|-----------|-------------|
| `onCellClick` | `Future<void> Function(int id, String column, dynamic cellData)?` | Triggered when a cell is clicked |
| `onSelectionChanged` | `Future<void> Function(String selectedJson)?` | Triggered when row selection changes |
| `onPageChange` | `Future<void> Function(int pageIndex)?` | Triggered when page changes (1-based) |
| `onDataChanged` | `Future<void> Function(String updatedJson)?` | Triggered when data is modified |

---

## JSON Structure

### Headers JSON Format

Each header object supports the following properties:

```json
{
  "key": "columnKey",        // Required: Column identifier
  "label": "Display Name",   // Required: Header text
  "width": 150,              // Optional: Column width in pixels (default: 150)
  "sortable": true,          // Optional: Enable sorting (default: false)
  "align": "left",           // Optional: "left" | "center" | "right" (default: "left")
  "clickable": false         // Optional: Make cells in this column clickable (default: false)
}
```

**Example:**

```dart
String headers = jsonEncode([
  {
    'key': 'id',
    'label': 'ID',
    'width': 80,
    'sortable': true,
    'align': 'center',
  },
  {
    'key': 'name',
    'label': 'Full Name',
    'width': 200,
    'sortable': true,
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
]);
```

### Data JSON Format

The data JSON can be structured in two ways:

**Option 1: Full Structure**
```json
{
  "headers": [...],  // Optional: Can define headers here
  "rows": [
    {
      "id": 1,                    // Required: Unique row identifier
      "columnKey": "value",       // Data for each column
      "disableCheckbox": false,   // Optional: Disable checkbox for this row
      "disableEdit": false,       // Optional: Disable edit action for this row
      "nonClickable": false       // Optional: Make this row non-clickable
    }
  ]
}
```

**Option 2: Rows Only**
```json
{
  "rows": [...]
}
```

**Example:**

```dart
String data = jsonEncode({
  'rows': [
    {
      'id': 1,
      'name': 'Rajesh Kumar',
      'department': 'Engineering',
      'salary': 85000,
      'status': 'Active',
    },
    {
      'id': 2,
      'name': 'Priya Sharma',
      'department': 'Marketing',
      'salary': 72000,
      'status': 'Active',
      'disableCheckbox': true,  // This row cannot be selected
    },
    {
      'id': 3,
      'name': 'Amit Patel',
      'department': 'Sales',
      'salary': 68000,
      'status': 'Inactive',
      'disableEdit': true,      // This row cannot be edited
      'nonClickable': true,     // This row is not clickable
    },
  ],
});
```

---

## Row-Level Flags

Control individual row behavior with these flags:

| Flag | Type | Description |
|------|------|-------------|
| `disableCheckbox` | `bool` | Prevents checkbox selection for this row |
| `disableEdit` | `bool` | Disables edit button for this row |
| `nonClickable` | `bool` | Makes entire row non-clickable |

---

## Advanced Examples

### Example 1: Employee Table with Selection and Actions

```dart
AdvancedDataTable(
  width: double.infinity,
  height: 600,
  jsonData: employeeData,
  jsonHeadings: employeeHeaders,
  tableLabel: 'Employee Management',
  rowsPerPage: 10,
  totalPages: 5,
  showCheckbox: true,
  showEditAction: true,
  onCellClick: (id, column, cellData) async {
    if (column == 'edit') {
      print('Edit clicked for employee ID: $id');
      // Navigate to edit screen or show dialog
    } else if (column == 'name') {
      print('Employee name clicked: $cellData');
      // Show employee details
    }
  },
  onSelectionChanged: (selectedJson) async {
    final selected = jsonDecode(selectedJson) as List;
    print('Selected ${selected.length} employees');
    // Perform bulk actions
  },
  onPageChange: (pageIndex) async {
    print('Loading page $pageIndex');
    // Fetch data for new page
  },
)
```

### Example 2: Product Inventory with Pagination

```dart
AdvancedDataTable(
  jsonData: productsData,
  jsonHeadings: productsHeaders,
  tableLabel: 'Product Inventory',
  rowsPerPage: 15,
  totalPages: 10,
  showCheckbox: true,
  showEditAction: true,
  height: 700,
  onCellClick: (id, column, cellData) async {
    if (column == 'productName') {
      // Navigate to product detail page
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProductDetailPage(productId: id),
        ),
      );
    }
  },
  onSelectionChanged: (selectedJson) async {
    final selected = jsonDecode(selectedJson) as List;
    setState(() {
      selectedProducts = selected;
    });
  },
)
```

### Example 3: Simple Read-Only Table

```dart
AdvancedDataTable(
  jsonData: taskData,
  jsonHeadings: taskHeaders,
  tableLabel: 'Task List',
  rowsPerPage: 20,
  totalPages: 1,  // No pagination shown
  showCheckbox: false,
  showEditAction: false,
  height: 500,
  onCellClick: (id, column, cellData) async {
    print('Task clicked: $cellData');
  },
)
```

---

## Responsive Design

The table automatically adapts to different screen sizes:

- **Mobile**: Horizontal scrolling enabled
- **Tablet**: Optimal column widths
- **Web**: Full table display with keyboard navigation

### Responsive Width Example

```dart
LayoutBuilder(
  builder: (context, constraints) {
    return AdvancedDataTable(
      width: constraints.maxWidth,
      height: constraints.maxHeight * 0.8,
      jsonData: data,
      jsonHeadings: headers,
      tableLabel: 'Responsive Table',
    );
  },
)
```

---

## Pagination Behavior

Pagination is **automatically hidden** when `totalPages <= 1`.

### Pagination Controls:
- **Previous Button**: Disabled on page 1
- **Page Numbers**: Shows up to 5 page buttons
- **Next Button**: Disabled on last page
- **Page Index**: Returns 1-based page number

### Pagination Example:

```dart
int currentPage = 1;
const int itemsPerPage = 10;

AdvancedDataTable(
  rowsPerPage: itemsPerPage,
  totalPages: (totalItems / itemsPerPage).ceil(),
  onPageChange: (pageIndex) async {
    setState(() {
      currentPage = pageIndex;
    });
    // Fetch data for new page from API
    await fetchDataForPage(pageIndex);
  },
  // ... other parameters
)
```

---

## Sorting

Sorting is enabled per-column via the `sortable` flag in headers.

### How Sorting Works:
1. Click column header to sort ascending
2. Click again to sort descending
3. Arrow icon indicates sort direction
4. Only columns with `sortable: true` can be sorted

**Sorting Example:**

```dart
String headers = jsonEncode([
  {
    'key': 'name',
    'label': 'Name',
    'sortable': true,  // Enable sorting
    'width': 200,
  },
  {
    'key': 'date',
    'label': 'Date',
    'sortable': true,  // Enable sorting
    'width': 150,
  },
  {
    'key': 'actions',
    'label': 'Actions',
    'sortable': false,  // Disable sorting
    'width': 100,
  },
]);
```

---

## Cell Click Handling

Cells can be made clickable using the `clickable` flag in headers.

### Click Behavior:
- Returns row `id`, column `key`, and `cellData`
- Respects `nonClickable` row flag
- Different cells can have different click handlers

**Example:**

```dart
onCellClick: (id, column, cellData) async {
  switch (column) {
    case 'name':
      // Show user profile
      showUserProfile(id);
      break;
    case 'email':
      // Open email client
      launchEmail(cellData);
      break;
    case 'edit':
      // Open edit dialog
      showEditDialog(id);
      break;
    default:
      print('Clicked cell - ID: $id, Column: $column, Data: $cellData');
  }
}
```

---

## Checkbox Selection

Multi-row selection with select-all functionality.

### Selection Features:
- **Select All**: Checkbox in header selects all visible rows on current page
- **Individual Selection**: Click row checkboxes
- **Disabled Rows**: Rows with `disableCheckbox: true` cannot be selected
- **Page-Scoped**: Selection is limited to current page

**Selection Handling:**

```dart
Set<int> selectedRowIds = {};

AdvancedDataTable(
  showCheckbox: true,
  onSelectionChanged: (selectedJson) async {
    final selected = jsonDecode(selectedJson) as List;
    
    setState(() {
      selectedRowIds = selected.map((row) => row['id'] as int).toSet();
    });
    
    print('Selected rows: $selectedRowIds');
    
    // Perform bulk actions
    if (selected.isNotEmpty) {
      showBulkActionButtons();
    }
  },
  // ... other parameters
)
```

---

## Sticky Action Column

The sticky action column remains visible during horizontal scrolling.

### Action Column Features:
- **Right-Aligned**: Always visible on right side
- **Overlays Content**: Stays fixed while content scrolls
- **Edit Button**: Default icon button for each row
- **Disabled Rows**: Rows with `disableEdit: true` have disabled button

**Action Handling:**

```dart
AdvancedDataTable(
  showEditAction: true,
  onCellClick: (id, column, cellData) async {
    if (column == 'edit') {
      // cellData contains the entire row data
      final row = cellData as Map<String, dynamic>;
      
      // Navigate to edit page
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => EditPage(rowData: row),
        ),
      );
    }
  },
  // ... other parameters
)
```

---

## Empty State

When no data is available, the table displays a friendly empty state.

### Empty State Display:
- Icon: Inbox outline
- Message: "No Data Found"
- Centered in table body

---

## Footer Information

The footer displays record counts and pagination controls.

### Footer Layout:
- **Left**: "Showing X of Y Records"
  - X = visible rows on current page
  - Y = total rows
- **Right**: Pagination controls (if totalPages > 1)

---

## FlutterFlow Integration

This component is fully compatible with FlutterFlow.

### FlutterFlow Setup:

1. **Add Component**:
   - Copy `advanced_data_table.dart` to your FlutterFlow project
   - Import in your page: `import 'package:your_app/widgets/advanced_data_table.dart';`

2. **Create JSON Variables**:
   ```dart
   // Page State Variables
   String tableData = jsonEncode({'rows': [...]});
   String tableHeaders = jsonEncode([...]);
   ```

3. **Add to Widget Tree**:
   - Use Custom Widget
   - Configure parameters
   - Wire up callbacks to Actions

4. **Handle Callbacks**:
   ```dart
   // In FlutterFlow Action
   Future<void> handleCellClick(int id, String column, dynamic cellData) async {
     // Your logic here
     setState(() {
       selectedId = id;
     });
   }
   ```

---

## Performance Tips

1. **Pagination**: Use server-side pagination for large datasets
2. **Column Width**: Define explicit widths to avoid layout shifts
3. **Scroll Performance**: Limit visible rows per page (10-50)
4. **JSON Caching**: Cache parsed JSON if data doesn't change frequently
5. **Lazy Loading**: Fetch data on-demand per page

---

## Common Use Cases

### 1. Employee Directory
- Show employee list with department, email, phone
- Enable sorting by name, department
- Add edit actions for HR
- Bulk selection for email campaigns

### 2. Product Catalog
- Display products with images, price, stock
- Sortable by price, category
- Clickable product names for details
- Bulk actions for inventory management

### 3. Transaction History
- Show transaction records with date, amount, status
- Sortable by date, amount
- Pagination for large datasets
- Export selected transactions

### 4. Order Management
- Display orders with customer, date, total
- Clickable order IDs for details
- Edit actions for status updates
- Filter and bulk actions

### 5. User Management
- List users with role, status, last login
- Sortable by multiple columns
- Disable checkboxes for admin users
- Bulk user operations

---

## Troubleshooting

### Issue: Headers not displaying
**Solution**: Ensure `jsonHeadings` contains valid JSON with required fields (`key`, `label`)

### Issue: Sorting not working
**Solution**: Verify `sortable: true` is set in header configuration

### Issue: Pagination not showing
**Solution**: Set `totalPages > 1` to display pagination controls

### Issue: Callbacks not firing
**Solution**: Ensure callbacks are passed as parameters and handle async properly

### Issue: Horizontal scroll not syncing
**Solution**: ScrollControllers are managed internally - ensure table has defined width

### Issue: JSON parse errors
**Solution**: Use `jsonEncode()` to generate JSON, handle double-encoded JSON

---

## Future Enhancements

Potential features for future versions:
- Column reordering via drag-and-drop
- Column visibility toggle
- Advanced filtering
- Export to CSV/Excel
- Custom cell renderers
- Inline editing
- Row expansion for nested data
- Virtual scrolling for massive datasets

---

## Support

For issues, questions, or contributions, please refer to the project documentation.

---

## License

This component is part of the ICICI Chakra UI library.

---

**Version**: 1.0.0  
**Last Updated**: December 19, 2025
