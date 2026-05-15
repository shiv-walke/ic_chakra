# Quick Start Guide - Advanced Data Table

## 🚀 Get Started in 5 Minutes

### Step 1: Navigate to Examples
1. Run your Flutter app: `flutter run`
2. From the Components screen, tap **"Advanced Data Table"**
3. Explore the 4 different examples

### Step 2: Basic Implementation

Copy and paste this minimal example:

```dart
import 'dart:convert';
import 'package:flutter/material.dart';
import '../widgets/advanced_data_table.dart';

class MyTablePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Table')),
      body: AdvancedDataTable(
        // Required parameters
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
        
        // Optional: Set height
        height: 400,
      ),
    );
  }
}
```

### Step 3: Add Features

Enable checkboxes and edit actions:

```dart
AdvancedDataTable(
  jsonData: yourData,
  jsonHeadings: yourHeaders,
  tableLabel: 'Employees',
  height: 600,
  
  // Enable features
  showCheckbox: true,
  showEditAction: true,
  
  // Handle events
  onCellClick: (id, column, data) async {
    print('Cell clicked: $data');
  },
  onSelectionChanged: (json) async {
    final selected = jsonDecode(json);
    print('Selected: ${selected.length}');
  },
)
```

### Step 4: Add Pagination

Enable pagination for large datasets:

```dart
AdvancedDataTable(
  jsonData: yourData,
  jsonHeadings: yourHeaders,
  tableLabel: 'Products',
  
  // Pagination
  rowsPerPage: 10,
  totalPages: 5,
  
  onPageChange: (pageIndex) async {
    // Fetch data for new page
    print('Page $pageIndex');
  },
)
```

## 📋 JSON Structure Cheat Sheet

### Headers
```dart
String headers = jsonEncode([
  {
    'key': 'columnName',      // Required: Column identifier
    'label': 'Display Name',  // Required: Header text
    'width': 150,             // Optional: Column width (default: 150)
    'sortable': true,         // Optional: Enable sorting (default: false)
    'align': 'left',          // Optional: left|center|right (default: left)
    'clickable': false,       // Optional: Make cells clickable (default: false)
  },
]);
```

### Data
```dart
String data = jsonEncode({
  'rows': [
    {
      'id': 1,                    // Required: Unique row ID
      'columnName': 'value',      // Your data
      'disableCheckbox': false,   // Optional: Disable checkbox
      'disableEdit': false,       // Optional: Disable edit button
      'nonClickable': false,      // Optional: Make row non-clickable
    },
  ],
});
```

## 🎯 Common Use Cases

### Employee Directory
```dart
String headers = jsonEncode([
  {'key': 'name', 'label': 'Employee', 'width': 200, 'sortable': true, 'clickable': true},
  {'key': 'department', 'label': 'Department', 'width': 150, 'sortable': true},
  {'key': 'email', 'label': 'Email', 'width': 250, 'clickable': true},
]);
```

### Product List
```dart
String headers = jsonEncode([
  {'key': 'sku', 'label': 'SKU', 'width': 120, 'sortable': true},
  {'key': 'name', 'label': 'Product', 'width': 250, 'sortable': true, 'clickable': true},
  {'key': 'price', 'label': 'Price', 'width': 100, 'sortable': true, 'align': 'right'},
  {'key': 'stock', 'label': 'Stock', 'width': 80, 'align': 'center'},
]);
```

### Task List
```dart
String headers = jsonEncode([
  {'key': 'task', 'label': 'Task', 'width': 300, 'sortable': true},
  {'key': 'priority', 'label': 'Priority', 'width': 100, 'sortable': true},
  {'key': 'dueDate', 'label': 'Due Date', 'width': 120, 'sortable': true, 'align': 'center'},
]);
```

## ⚡ Pro Tips

1. **Hide Pagination**: Set `totalPages = 1` to hide pagination controls

2. **Make Cells Clickable**: Add `'clickable': true` to header

3. **Disable Specific Rows**: Add flags to row data
   ```dart
   {'id': 5, 'name': 'Admin', 'disableEdit': true}
   ```

4. **Handle Edit Click**: Check column name in callback
   ```dart
   onCellClick: (id, column, data) async {
     if (column == 'edit') {
       showEditDialog(id);
     }
   }
   ```

5. **Get Selected Rows**: Parse JSON in selection callback
   ```dart
   onSelectionChanged: (json) async {
     final selected = jsonDecode(json) as List;
     // Process selected rows
   }
   ```

## 🔍 Troubleshooting

### Table not showing?
- Check that you've provided `height` parameter
- Verify JSON is valid using `jsonEncode()`

### Pagination not visible?
- Ensure `totalPages > 1`

### Sorting not working?
- Add `'sortable': true` to header configuration

### Callbacks not firing?
- Verify callback functions are async: `async { ... }`
- Check that you're passing the callback to the widget

## 📚 Learn More

- **Full Guide**: `ADVANCED_DATA_TABLE_GUIDE.md`
- **Quick Reference**: `DATA_TABLE_QUICK_REFERENCE.md`
- **Architecture**: `ARCHITECTURE_DIAGRAM.md`
- **Examples**: `lib/screens/data_table_examples.dart`

## 🎓 Next Steps

1. ✅ Run the example app
2. ✅ Review the 4 example implementations
3. ✅ Copy minimal example to your project
4. ✅ Customize headers and data
5. ✅ Add callbacks for interactions
6. ✅ Style to match your design system

## 💡 Need Help?

Check these files in order:
1. `DATA_TABLE_QUICK_REFERENCE.md` - Quick answers
2. `lib/screens/data_table_examples.dart` - Working examples
3. `ADVANCED_DATA_TABLE_GUIDE.md` - Comprehensive docs
4. `lib/screens/advanced_data_table_usage_example.dart` - Full implementation

---

**Happy Coding! 🚀**
