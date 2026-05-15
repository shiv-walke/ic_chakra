import 'dart:convert';
import 'package:flutter/material.dart';

/// Advanced Data Table Component
///
/// A fully dynamic, reusable data table with:
/// - JSON-based headers and rows
/// - Checkbox selection
/// - Sticky action column
/// - Pagination
/// - Cell click handling
/// - Row-level disable flags
/// - Synced horizontal scrolling
class AdvancedDataTable extends StatefulWidget {
  final double? width;
  final double? height;

  /// JSON string containing table data
  /// Format: { "headers": [...], "rows": [...] }
  final String jsonData;

  /// JSON string for header configuration
  final String jsonHeadings;

  /// Table title/label
  final String tableLabel;

  /// Number of rows per page
  final int rowsPerPage;

  /// Total number of pages
  final int totalPages;

  /// Show checkbox column
  final bool showCheckbox;

  /// Show edit action column
  final bool showEditAction;

  /// Callback when cell is clicked
  final Future<void> Function(int id, String column, dynamic cellData)?
  onCellClick;

  /// Callback when selection changes
  final Future<void> Function(String selectedJson)? onSelectionChanged;

  /// Callback when page changes
  final Future<void> Function(int pageIndex)? onPageChange;

  /// Callback when data changes
  final Future<void> Function(String updatedJson)? onDataChanged;

  const AdvancedDataTable({
    super.key,
    this.width,
    this.height,
    required this.jsonData,
    required this.jsonHeadings,
    required this.tableLabel,
    this.rowsPerPage = 10,
    this.totalPages = 1,
    this.showCheckbox = false,
    this.showEditAction = false,
    this.onCellClick,
    this.onSelectionChanged,
    this.onPageChange,
    this.onDataChanged,
  });

  @override
  State<AdvancedDataTable> createState() => _AdvancedDataTableState();
}

class _AdvancedDataTableState extends State<AdvancedDataTable> {
  final ScrollController _headerScrollController = ScrollController();
  final ScrollController _bodyScrollController = ScrollController();

  List<Map<String, dynamic>> _headers = [];
  List<Map<String, dynamic>> _rows = [];
  final Set<int> _selectedRowIds = {};
  int _currentPage = 1;
  String? _sortColumn;
  bool _sortAscending = true;

  @override
  void initState() {
    super.initState();
    _parseJsonData();
  }

  @override
  void didUpdateWidget(AdvancedDataTable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.jsonData != widget.jsonData ||
        oldWidget.jsonHeadings != widget.jsonHeadings) {
      _parseJsonData();
    }
  }

  void _parseJsonData() {
    try {
      // Parse headers
      dynamic headersData = _parseJson(widget.jsonHeadings);
      if (headersData is List) {
        _headers = headersData
            .map((e) => Map<String, dynamic>.from(e as Map))
            .toList();
      }

      // Parse data
      dynamic tableData = _parseJson(widget.jsonData);
      if (tableData is Map) {
        if (tableData['headers'] != null && tableData['headers'] is List) {
          _headers = (tableData['headers'] as List)
              .map((e) => Map<String, dynamic>.from(e as Map))
              .toList();
        }
        if (tableData['rows'] != null && tableData['rows'] is List) {
          _rows = (tableData['rows'] as List)
              .map((e) => Map<String, dynamic>.from(e as Map))
              .toList();
        }
      }

      // Clear selections when data changes
      _selectedRowIds.clear();
    } catch (e) {
      debugPrint('Error parsing JSON data: $e');
      _headers = [];
      _rows = [];
    }
  }

  dynamic _parseJson(String jsonString) {
    try {
      var decoded = jsonDecode(jsonString);
      // Handle double-encoded JSON
      if (decoded is String) {
        decoded = jsonDecode(decoded);
      }
      return decoded;
    } catch (e) {
      debugPrint('JSON parse error: $e');
      return null;
    }
  }

  void _handleSort(String columnKey) {
    final header = _headers.firstWhere(
      (h) => h['key'] == columnKey,
      orElse: () => {},
    );

    final isSortable = header['sortable'] == true;
    if (!isSortable) return;

    setState(() {
      if (_sortColumn == columnKey) {
        _sortAscending = !_sortAscending;
      } else {
        _sortColumn = columnKey;
        _sortAscending = true;
      }

      _rows.sort((a, b) {
        final aVal = a[columnKey];
        final bVal = b[columnKey];

        if (aVal == null && bVal == null) return 0;
        if (aVal == null) return 1;
        if (bVal == null) return -1;

        int comparison = 0;
        if (aVal is num && bVal is num) {
          comparison = aVal.compareTo(bVal);
        } else {
          comparison = aVal.toString().compareTo(bVal.toString());
        }

        return _sortAscending ? comparison : -comparison;
      });
    });
  }

  void _handleSelectAll(bool? value) {
    setState(() {
      if (value == true) {
        // Select all rows on current page that are not disabled
        _selectedRowIds.addAll(
          _getCurrentPageRows()
              .where((row) => row['disableCheckbox'] != true)
              .map((row) => row['id'] as int),
        );
      } else {
        // Deselect all rows on current page
        _selectedRowIds.removeAll(
          _getCurrentPageRows().map((row) => row['id'] as int),
        );
      }
      _notifySelectionChanged();
    });
  }

  void _handleRowSelection(int id, bool? value) {
    setState(() {
      if (value == true) {
        _selectedRowIds.add(id);
      } else {
        _selectedRowIds.remove(id);
      }
      _notifySelectionChanged();
    });
  }

  void _notifySelectionChanged() {
    if (widget.onSelectionChanged != null) {
      final selectedRows = _rows
          .where((row) => _selectedRowIds.contains(row['id']))
          .toList();
      final selectedJson = jsonEncode(selectedRows);
      widget.onSelectionChanged!(selectedJson);
    }
  }

  void _handleCellClick(Map<String, dynamic> row, String columnKey) {
    if (row['nonClickable'] == true) return;

    if (widget.onCellClick != null) {
      final id = row['id'] as int;
      final cellData = row[columnKey];
      widget.onCellClick!(id, columnKey, cellData);
    }
  }

  void _handleEditClick(Map<String, dynamic> row) {
    if (widget.onCellClick != null) {
      final id = row['id'] as int;
      widget.onCellClick!(id, 'edit', row);
    }
  }

  List<Map<String, dynamic>> _getCurrentPageRows() {
    final startIndex = (_currentPage - 1) * widget.rowsPerPage;
    final endIndex = startIndex + widget.rowsPerPage;
    return _rows.sublist(
      startIndex,
      endIndex > _rows.length ? _rows.length : endIndex,
    );
  }

  bool _areAllCurrentPageRowsSelected() {
    final currentPageRows = _getCurrentPageRows();
    final selectableRows = currentPageRows
        .where((row) => row['disableCheckbox'] != true)
        .toList();

    if (selectableRows.isEmpty) return false;

    return selectableRows.every((row) => _selectedRowIds.contains(row['id']));
  }

  void _handlePageChange(int newPage) {
    setState(() {
      _currentPage = newPage;
    });
    if (widget.onPageChange != null) {
      widget.onPageChange!(newPage);
    }
  }

  @override
  void dispose() {
    _headerScrollController.dispose();
    _bodyScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayRows = _getCurrentPageRows();
    final totalRecords = _rows.length;
    final showingCount = displayRows.length;
    final showPagination = widget.totalPages > 1;

    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.tableLabel.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                widget.tableLabel,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

          _buildTableHeader(),

          const Divider(height: 1),

          Expanded(
            child: _rows.isEmpty
                ? _buildEmptyState()
                : _buildTableBody(displayRows),
          ),

          const Divider(height: 1),

          _buildFooter(showingCount, totalRecords, showPagination),
        ],
      ),
    );
  }

  Widget _buildTableBody(List<Map<String, dynamic>> displayRows) {
    // Single horizontal scroller for all rows, with sticky Actions column
    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification scrollNotification) {
        if (scrollNotification.metrics.axis == Axis.horizontal &&
            scrollNotification is ScrollUpdateNotification) {
          if (_headerScrollController.hasClients) {
            _headerScrollController.jumpTo(_bodyScrollController.offset);
          }
        }
        return false;
      },
      child: ListView(
        physics: const ClampingScrollPhysics(),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Scrollable main area (checkbox + data columns)
              Expanded(
                child: Scrollbar(
                  controller: _bodyScrollController,
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    controller: _bodyScrollController,
                    scrollDirection: Axis.horizontal,
                    physics: const ClampingScrollPhysics(),
                    child: SizedBox(
                      width:
                          (widget.showCheckbox ? 60.0 : 0.0) +
                          _calculateHeaderWidth(),
                      child: Column(
                        children: displayRows.map((row) {
                          final id = row['id'] as int;
                          final isDisabled = row['disableCheckbox'] == true;
                          final isSelected = _selectedRowIds.contains(id);

                          return Container(
                            height: 56,
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.blue.shade50 : null,
                              border: Border(
                                bottom: BorderSide(color: Colors.grey.shade200),
                              ),
                            ),
                            child: Row(
                              children: [
                                if (widget.showCheckbox)
                                  Container(
                                    width: 60,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    alignment: Alignment.center,
                                    child: Checkbox(
                                      value: isSelected,
                                      onChanged: isDisabled
                                          ? null
                                          : (value) =>
                                                _handleRowSelection(id, value),
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                  ),
                                // Data cells
                                _buildRow(row, isSelected),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),

              // Sticky action column aligned with rows
              if (widget.showEditAction)
                Container(
                  width: 100,
                  decoration: BoxDecoration(
                    border: Border(
                      left: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                  child: Column(
                    children: displayRows.map((row) {
                      final isEditDisabled = row['disableEdit'] == true;
                      return Container(
                        height: 56,
                        alignment: Alignment.center,
                        child: IconButton(
                          icon: const Icon(Icons.edit, size: 20),
                          onPressed: isEditDisabled
                              ? null
                              : () => _handleEditClick(row),
                          tooltip: 'Edit',
                        ),
                      );
                    }).toList(),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      color: Colors.grey.shade100,
      child: Row(
        children: [
          // Scrollable headers
          Expanded(
            child: SingleChildScrollView(
              controller: _headerScrollController,
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              child: SizedBox(
                width:
                    (widget.showCheckbox ? 60.0 : 0.0) +
                    _calculateHeaderWidth(),
                child: Row(
                  children: [
                    if (widget.showCheckbox)
                      Container(
                        width: 60,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 12,
                        ),
                        child: Checkbox(
                          value: _areAllCurrentPageRowsSelected(),
                          onChanged: _handleSelectAll,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                    ..._headers.map((header) {
                      final columnKey = header['key'] as String;
                      final label = header['label'] as String? ?? columnKey;
                      final sortable = header['sortable'] == true;
                      final alignment = _getAlignment(header['align']);
                      final width =
                          (header['width'] as num?)?.toDouble() ?? 150.0;

                      return InkWell(
                        onTap: sortable ? () => _handleSort(columnKey) : null,
                        child: Container(
                          width: width,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          child: Row(
                            mainAxisAlignment:
                                alignment == Alignment.centerRight
                                ? MainAxisAlignment.end
                                : alignment == Alignment.center
                                ? MainAxisAlignment.center
                                : MainAxisAlignment.start,
                            children: [
                              Flexible(
                                child: Text(
                                  label,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (sortable) ...[
                                const SizedBox(width: 4),
                                Icon(
                                  _sortColumn == columnKey
                                      ? (_sortAscending
                                            ? Icons.arrow_upward
                                            : Icons.arrow_downward)
                                      : Icons.unfold_more,
                                  size: 16,
                                  color: _sortColumn == columnKey
                                      ? Colors.blue
                                      : Colors.grey,
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),

          // Sticky action column
          if (widget.showEditAction)
            Container(
              width: 100,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                border: Border(left: BorderSide(color: Colors.grey.shade300)),
              ),
              child: const Text(
                'Actions',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRow(Map<String, dynamic> row, bool isSelected) {
    final isNonClickable = row['nonClickable'] == true;

    return Row(
      children: _headers.map((header) {
        final columnKey = header['key'] as String;
        final cellData = row[columnKey];
        final alignment = _getAlignment(header['align']);
        final width = (header['width'] as num?)?.toDouble() ?? 150.0;
        final clickable = header['clickable'] == true;

        return InkWell(
          onTap: clickable && !isNonClickable
              ? () => _handleCellClick(row, columnKey)
              : null,
          child: Container(
            width: width,
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            alignment: alignment,
            child: Text(
              cellData?.toString() ?? '',
              style: TextStyle(
                fontSize: 14,
                color: clickable ? Colors.blue : Colors.black87,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No Data Found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter(int showingCount, int totalRecords, bool showPagination) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Record count
          Text(
            'Showing $showingCount of $totalRecords Records',
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),

          // Pagination
          if (showPagination)
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: _currentPage > 1
                      ? () => _handlePageChange(_currentPage - 1)
                      : null,
                  tooltip: 'Previous',
                ),
                ..._buildPageNumbers(),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: _currentPage < widget.totalPages
                      ? () => _handlePageChange(_currentPage + 1)
                      : null,
                  tooltip: 'Next',
                ),
              ],
            ),
        ],
      ),
    );
  }

  List<Widget> _buildPageNumbers() {
    List<Widget> pageButtons = [];

    // Show max 5 page buttons
    int start = _currentPage - 2;
    int end = _currentPage + 2;

    if (start < 1) {
      start = 1;
      end = 5;
    }

    if (end > widget.totalPages) {
      end = widget.totalPages;
      start = widget.totalPages - 4;
      if (start < 1) start = 1;
    }

    for (int i = start; i <= end; i++) {
      pageButtons.add(
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: _currentPage == i
              ? Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '$i',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              : InkWell(
                  onTap: () => _handlePageChange(i),
                  child: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '$i',
                      style: const TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
        ),
      );
    }

    return pageButtons;
  }

  double _calculateTotalWidth() {
    double totalWidth = 0;
    for (var header in _headers) {
      totalWidth += (header['width'] as num?)?.toDouble() ?? 150.0;
    }
    return totalWidth;
  }

  double _calculateHeaderWidth() {
    return _calculateTotalWidth();
  }

  Alignment _getAlignment(dynamic align) {
    if (align == 'center') return Alignment.center;
    if (align == 'right') return Alignment.centerRight;
    return Alignment.centerLeft;
  }
}
