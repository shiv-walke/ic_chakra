# Advanced Data Table - Quick Reference

## Import
```dart
import 'package:your_app/widgets/advanced_data_table.dart';
```

## Minimal Example
```dart
AdvancedDataTable(
  jsonData: jsonEncode({'rows': [...]}),
  jsonHeadings: jsonEncode([...]),
  tableLabel: 'My Table',
  height: 400,
)
```

## All Parameters
```dart
AdvancedDataTable(
  // Size
  width: double.infinity,
  height: 600,
  
  // Data (Required)
  jsonData: employeeData,
  jsonHeadings: employeeHeaders,
  tableLabel: 'Employees',
  
  // Pagination
  rowsPerPage: 10,
  totalPages: 5,
  
  // Features
  showCheckbox: true,
  showEditAction: true,
  
  // Callbacks
  onCellClick: (id, column, cellData) async {
    print('Cell clicked: $cellData');
  },
  onSelectionChanged: (selectedJson) async {
    final selected = jsonDecode(selectedJson);
    print('Selected: ${selected.length}');
  },
  onPageChange: (pageIndex) async {
    print('Page: $pageIndex');
  },
  onDataChanged: (updatedJson) async {
    print('Data changed');
  },
)
```

## Header JSON Template
```dart
String headers = jsonEncode([
  {
    'key': 'id',              // Required
    'label': 'ID',            // Required
    'width': 80,              // Optional (default: 150)
    'sortable': true,         // Optional (default: false)
    'align': 'center',        // Optional: left|center|right
    'clickable': false,       // Optional (default: false)
  },
]);
```

## Data JSON Template
```dart
String data = jsonEncode({
  'rows': [
    {
      'id': 1,                    // Required
      'columnKey': 'value',       // Your data
      'disableCheckbox': false,   // Optional
      'disableEdit': false,       // Optional
      'nonClickable': false,      // Optional
    },
  ],
});
```

## Row Flags
- `disableCheckbox: true` - Cannot select this row
- `disableEdit: true` - Cannot edit this row
- `nonClickable: true` - Row is not clickable

## Header Alignment
- `'align': 'left'` - Default
- `'align': 'center'`
- `'align': 'right'`

## Pagination Control
- Set `totalPages = 1` to hide pagination
- Set `totalPages > 1` to show pagination
- Page index returned is 1-based

## Callback Patterns

### Cell Click
```dart
onCellClick: (id, column, cellData) async {
  if (column == 'edit') {
    // Edit button clicked
    showEditDialog(id);
  } else if (column == 'name') {
    // Name cell clicked
    showDetails(id);
  }
}
```

### Selection Changed
```dart
onSelectionChanged: (selectedJson) async {
  final selected = jsonDecode(selectedJson) as List;
  setState(() {
    selectedIds = selected.map((r) => r['id'] as int).toList();
  });
}
```

### Page Change
```dart
onPageChange: (pageIndex) async {
  setState(() {
    currentPage = pageIndex;
  });
  await fetchDataForPage(pageIndex);
}
```

## Common Patterns

### Employee Table
```dart
AdvancedDataTable(
  jsonData: employeeData,
  jsonHeadings: employeeHeaders,
  tableLabel: 'Employees',
  rowsPerPage: 10,
  totalPages: 5,
  showCheckbox: true,
  showEditAction: true,
  height: 600,
)
```

### Read-Only Table
```dart
AdvancedDataTable(
  jsonData: data,
  jsonHeadings: headers,
  tableLabel: 'Report',
  totalPages: 1,
  showCheckbox: false,
  showEditAction: false,
  height: 400,
)
```

### Sortable List
```dart
String headers = jsonEncode([
  {'key': 'name', 'label': 'Name', 'sortable': true},
  {'key': 'value', 'label': 'Value', 'sortable': true},
]);
```

### Clickable Cells
```dart
String headers = jsonEncode([
  {'key': 'name', 'label': 'Name', 'clickable': true},
  {'key': 'email', 'label': 'Email', 'clickable': true},
]);
```

## Tips
1. Always use `jsonEncode()` for JSON parameters
2. Ensure each row has unique `id` field
3. Define column widths for better layout
4. Use `totalPages = 1` to hide pagination
5. Set explicit height for scrolling
6. Handle callbacks with async/await
7. Use row flags to control behavior per row

## Full Example
```dart
class MyTablePage extends StatefulWidget {
  @override
  State<MyTablePage> createState() => _MyTablePageState();
}

class _MyTablePageState extends State<MyTablePage> {
  String _lastAction = 'No action';
  
  String get headers => jsonEncode([
    {'key': 'id', 'label': 'ID', 'width': 80, 'sortable': true},
    {'key': 'name', 'label': 'Name', 'width': 200, 'sortable': true, 'clickable': true},
    {'key': 'email', 'label': 'Email', 'width': 250},
  ]);
  
  String get data => jsonEncode({
    'rows': [
      {'id': 1, 'name': 'John', 'email': 'john@example.com'},
      {'id': 2, 'name': 'Jane', 'email': 'jane@example.com'},
    ],
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text('Last Action: $_lastAction'),
          Expanded(
            child: AdvancedDataTable(
              jsonData: data,
              jsonHeadings: headers,
              tableLabel: 'Users',
              rowsPerPage: 10,
              totalPages: 1,
              showCheckbox: true,
              showEditAction: true,
              onCellClick: (id, column, cellData) async {
                setState(() {
                  _lastAction = 'Clicked: $column = $cellData';
                });
              },
              onSelectionChanged: (json) async {
                final selected = jsonDecode(json) as List;
                setState(() {
                  _lastAction = 'Selected: ${selected.length}';
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
```
