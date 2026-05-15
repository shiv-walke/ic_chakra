# Advanced Data Table - Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        ADVANCED DATA TABLE COMPONENT                     │
│                          (StatefulWidget)                                │
└─────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────┐
│                              INPUT LAYER                                 │
├─────────────────────────────────────────────────────────────────────────┤
│ Parameters:                                                              │
│  • width, height                     (Optional sizing)                   │
│  • jsonData                          (Required: table rows)              │
│  • jsonHeadings                      (Required: column config)           │
│  • tableLabel                        (Required: title)                   │
│  • rowsPerPage, totalPages           (Pagination config)                 │
│  • showCheckbox, showEditAction      (Feature flags)                     │
│                                                                           │
│ Callbacks:                                                               │
│  • onCellClick(id, column, data)     → Cell interactions                 │
│  • onSelectionChanged(json)          → Checkbox changes                  │
│  • onPageChange(pageIndex)           → Page navigation                   │
│  • onDataChanged(json)               → Data modifications                │
└─────────────────────────────────────────────────────────────────────────┘
                                     ↓
┌─────────────────────────────────────────────────────────────────────────┐
│                           JSON PARSING LAYER                             │
├─────────────────────────────────────────────────────────────────────────┤
│ _parseJsonData()                                                         │
│  • Parses jsonHeadings → List<Map<String, dynamic>>                     │
│  • Parses jsonData → List<Map<String, dynamic>>                         │
│  • Handles double-encoded JSON                                           │
│  • Error handling with try-catch                                         │
│  • Clears selections on data change                                      │
└─────────────────────────────────────────────────────────────────────────┘
                                     ↓
┌─────────────────────────────────────────────────────────────────────────┐
│                           STATE MANAGEMENT                               │
├─────────────────────────────────────────────────────────────────────────┤
│ Internal State:                                                          │
│  • _headers: List<Map>               (Parsed column configs)             │
│  • _rows: List<Map>                  (Parsed row data)                   │
│  • _selectedRowIds: Set<int>         (Current selections)                │
│  • _currentPage: int                 (Active page number)                │
│  • _sortColumn: String?              (Active sort column)                │
│  • _sortAscending: bool              (Sort direction)                    │
│                                                                           │
│ ScrollControllers:                                                       │
│  • _headerScrollController           (Header horizontal scroll)          │
│  • _bodyScrollController             (Body horizontal scroll)            │
│  • Synchronized via listener         (Keeps header aligned)              │
└─────────────────────────────────────────────────────────────────────────┘
                                     ↓
┌─────────────────────────────────────────────────────────────────────────┐
│                            BUILD HIERARCHY                               │
└─────────────────────────────────────────────────────────────────────────┘

Container (width × height, border, rounded)
 └─ Column
     ├─ Table Label (if provided)
     │   └─ Padding → Text (title)
     │
     ├─ TABLE HEADER (sticky at top)
     │   └─ Container (gray background)
     │       └─ Row
     │           ├─ [Checkbox Column] (if showCheckbox)
     │           │   └─ Select-all checkbox
     │           │
     │           ├─ [Scrollable Headers] (Expanded)
     │           │   └─ SingleChildScrollView (horizontal, synced)
     │           │       └─ Row
     │           │           └─ [For each header]
     │           │               └─ InkWell (sortable)
     │           │                   └─ Container
     │           │                       └─ Row
     │           │                           ├─ Text (label)
     │           │                           └─ Icon (sort indicator)
     │           │
     │           └─ [Action Column Header] (if showEditAction)
     │               └─ Container (fixed width, sticky)
     │                   └─ Text ("Actions")
     │
     ├─ Divider
     │
     ├─ TABLE BODY (Expanded)
     │   └─ Row
     │       ├─ [Checkbox Column] (if showCheckbox)
     │       │   └─ SizedBox (fixed width)
     │       │       └─ ListView.builder
     │       │           └─ [For each row]
     │       │               └─ Checkbox
     │       │                   • Respects disableCheckbox
     │       │                   • Highlights selected rows
     │       │
     │       ├─ [Scrollable Content] (Expanded)
     │       │   └─ SingleChildScrollView (horizontal)
     │       │       └─ SizedBox (calculated total width)
     │       │           └─ ListView.builder
     │       │               └─ [For each row]
     │       │                   └─ _buildRow()
     │       │                       └─ InkWell
     │       │                           └─ Container (row background)
     │       │                               └─ Row
     │       │                                   └─ [For each cell]
     │       │                                       └─ InkWell (if clickable)
     │       │                                           └─ Container
     │       │                                               └─ Text
     │       │
     │       └─ [Action Column Body] (if showEditAction)
     │           └─ Container (fixed width, sticky)
     │               └─ ListView.builder
     │                   └─ [For each row]
     │                       └─ IconButton (edit)
     │                           • Respects disableEdit
     │                           • Calls onCellClick
     │
     ├─ Divider
     │
     └─ FOOTER
         └─ Container (padding)
             └─ Row (space-between)
                 ├─ Text ("Showing X of Y Records")
                 │
                 └─ [Pagination] (if totalPages > 1)
                     └─ Row
                         ├─ IconButton (Previous)
                         ├─ [Page Numbers]
                         │   └─ _buildPageNumbers()
                         │       └─ [Up to 5 page buttons]
                         │           └─ Container (current: blue, others: border)
                         └─ IconButton (Next)

┌─────────────────────────────────────────────────────────────────────────┐
│                          INTERACTION FLOW                                │
└─────────────────────────────────────────────────────────────────────────┘

USER CLICKS CELL
 └─ InkWell.onTap()
     └─ _handleCellClick(row, column)
         ├─ Check if row['nonClickable'] == true → return
         ├─ Extract id, columnKey, cellData
         └─ Call widget.onCellClick(id, columnKey, cellData)
             └─ Parent widget handles action

USER CLICKS CHECKBOX
 └─ Checkbox.onChanged()
     └─ _handleRowSelection(id, value)
         ├─ Update _selectedRowIds Set
         ├─ setState() to rebuild
         └─ _notifySelectionChanged()
             ├─ Filter _rows for selected IDs
             ├─ Encode to JSON
             └─ Call widget.onSelectionChanged(json)
                 └─ Parent widget receives selections

USER CLICKS SELECT-ALL
 └─ Checkbox.onChanged()
     └─ _handleSelectAll(value)
         ├─ Get current page rows
         ├─ Filter out rows with disableCheckbox
         ├─ Add/remove from _selectedRowIds
         ├─ setState() to rebuild
         └─ _notifySelectionChanged()
             └─ Parent widget receives selections

USER CLICKS SORT HEADER
 └─ InkWell.onTap()
     └─ _handleSort(columnKey)
         ├─ Check if column.sortable == true
         ├─ Toggle _sortAscending or set new _sortColumn
         ├─ Sort _rows array in place
         └─ setState() to rebuild with new order

USER CHANGES PAGE
 └─ IconButton.onPressed() or Page Button
     └─ _handlePageChange(newPage)
         ├─ Update _currentPage
         ├─ setState() to rebuild
         └─ Call widget.onPageChange(newPage)
             └─ Parent widget can fetch new data

USER SCROLLS HORIZONTALLY
 └─ SingleChildScrollView (body)
     └─ _bodyScrollController.addListener()
         └─ _headerScrollController.jumpTo(offset)
             └─ Header syncs with body scroll

┌─────────────────────────────────────────────────────────────────────────┐
│                           DATA FLOW DIAGRAM                              │
└─────────────────────────────────────────────────────────────────────────┘

                                 Parent Widget
                                      │
                    ┌─────────────────┼─────────────────┐
                    ↓                 ↓                 ↓
              jsonData          jsonHeadings      Callbacks
                    │                 │                 │
                    └─────────┬───────┘                 │
                              ↓                         │
                      _parseJsonData()                  │
                              │                         │
                    ┌─────────┴─────────┐               │
                    ↓                   ↓               │
               _headers              _rows              │
                    │                   │               │
                    └─────────┬─────────┘               │
                              ↓                         │
                         build()                        │
                              │                         │
                    ┌─────────┴─────────┐               │
                    ↓                   ↓               │
          UI Component Tree      User Interactions      │
                                        │               │
                                        └───────────────┘
                                                ↓
                                         Parent Widget
                                        (receives events)

┌─────────────────────────────────────────────────────────────────────────┐
│                          FEATURE LAYERS                                  │
└─────────────────────────────────────────────────────────────────────────┘

Layer 1: BASE TABLE
 • Dynamic columns from JSON
 • Dynamic rows from JSON
 • Horizontal/vertical scrolling
 • Cell rendering with alignment
 • Empty state handling

Layer 2: SORTING
 • Per-column sortable flag
 • Sort direction toggle
 • Visual indicators (arrows)
 • Number/string comparison
 • Maintains selection state

Layer 3: SELECTION
 • Individual row checkboxes
 • Select-all functionality
 • Page-scoped selection
 • disableCheckbox flag support
 • Selected row highlighting
 • JSON output on change

Layer 4: ACTIONS
 • Sticky right column
 • Edit button per row
 • disableEdit flag support
 • Overlays scroll content
 • Conditional visibility

Layer 5: PAGINATION
 • Previous/Next navigation
 • Dynamic page buttons (max 5)
 • Smart range calculation
 • Auto-hide when not needed
 • 1-based page index

Layer 6: INTERACTIONS
 • Cell click handling
 • Clickable cell configuration
 • nonClickable row flag
 • Row hover states
 • Touch-friendly targets

┌─────────────────────────────────────────────────────────────────────────┐
│                       RESPONSIVE BEHAVIOR                                │
└─────────────────────────────────────────────────────────────────────────┘

Mobile (< 600px)
 • Horizontal scroll enabled
 • Touch-optimized targets (48dp)
 • Sticky columns work
 • Pagination stacks if needed

Tablet (600-1200px)
 • Optimal column widths
 • Better visibility
 • Smooth scrolling
 • All features visible

Desktop/Web (> 1200px)
 • Full table display
 • Keyboard navigation ready
 • Hover states active
 • Large viewport optimized

┌─────────────────────────────────────────────────────────────────────────┐
│                       PERFORMANCE OPTIMIZATION                           │
└─────────────────────────────────────────────────────────────────────────┘

1. EFFICIENT RENDERING
   • ListView.builder for rows (lazy loading)
   • Only visible items rendered
   • Fixed heights for better performance

2. SMART STATE MANAGEMENT
   • setState() only when necessary
   • Set-based selection (O(1) lookups)
   • Sorted data cached in _rows

3. SCROLL OPTIMIZATION
   • Reused ScrollControllers
   • Efficient sync via listeners
   • No unnecessary rebuilds

4. JSON PARSING
   • Parse once on data change
   • Cache parsed results
   • Error handling prevents crashes

5. MEMORY MANAGEMENT
   • Controllers disposed properly
   • No memory leaks
   • Efficient data structures

┌─────────────────────────────────────────────────────────────────────────┐
│                       FLUTTERFLOW COMPATIBILITY                          │
└─────────────────────────────────────────────────────────────────────────┘

✅ No Enums           → Uses strings for configuration
✅ No Async in build  → All async in callbacks
✅ JSON Parameters    → Easy to wire with page state
✅ Simple Types       → int, String, bool, double
✅ Future Callbacks   → Compatible with Actions
✅ String Returns     → JSON strings for data transfer
✅ Stateful Widget    → Manages internal state properly
✅ No Dependencies    → Pure Flutter, no packages

Integration Pattern:
1. Create page state variables (String for JSON)
2. Use Custom Widget
3. Pass page state variables as parameters
4. Wire callbacks to Actions
5. Update state in Actions
6. Table rebuilds automatically

┌─────────────────────────────────────────────────────────────────────────┐
│                              SUMMARY                                     │
└─────────────────────────────────────────────────────────────────────────┘

INPUTS: JSON data + JSON headers + config parameters
   ↓
PARSING: Robust JSON parsing with error handling
   ↓
STATE: Efficient state management with proper structures
   ↓
BUILD: Optimized widget tree with layers
   ↓
RENDER: Responsive, performant UI
   ↓
INTERACTION: User events → callbacks → parent widget
   ↓
OUTPUTS: JSON data + event callbacks

Total Lines of Code: ~600 lines
Complexity: Moderate-High
Performance: Optimized
Maintainability: High
Extensibility: Very High
Production Ready: YES ✅
```
