/// Dropdown item model for CustomDropdown component
class DropdownItem {
  final String label;
  final String value;

  const DropdownItem({required this.label, required this.value});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DropdownItem &&
          runtimeType == other.runtimeType &&
          value == other.value;

  @override
  int get hashCode => value.hashCode;
}
