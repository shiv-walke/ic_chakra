import 'package:flutter/material.dart';
import '../models/navigation_models.dart';
import '../config/text_styles.dart';

/// Reusable Side Menu (Sidebar) component.
///
/// Features:
/// - Collapsible/expandable with smooth animation
/// - One expanded parent at a time
/// - Submenu support
/// - Hover + selected states
/// - Icon-only rail in collapsed mode with tooltips
class CustomSideMenu extends StatefulWidget {
  final List<MenuItem> menuItems;
  final bool isCollapsed;
  final Future<void> Function(int id) onMenuTap;
  final VoidCallback onClose;

  const CustomSideMenu({
    super.key,
    required this.menuItems,
    required this.isCollapsed,
    required this.onMenuTap,
    required this.onClose,
  });

  @override
  State<CustomSideMenu> createState() => _CustomSideMenuState();
}

class _CustomSideMenuState extends State<CustomSideMenu> {
  int? expandedParentIndex;
  int? selectedParentIndex;
  int? selectedSubmenuIndex;
  int? hoveredIndex;

  @override
  Widget build(BuildContext context) {
    final width = widget.isCollapsed ? 80.0 : 280.0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: width,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Menu items
          Expanded(
            child: ListView.builder(
              itemCount: widget.menuItems.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                final item = widget.menuItems[index];
                return _buildMenuItem(context, item, index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, MenuItem item, int index) {
    final isExpanded = expandedParentIndex == index;
    final hasSubmenus = item.subMenus.isNotEmpty;

    if (widget.isCollapsed) {
      return Tooltip(
        message: item.title,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: hasSubmenus
                  ? () {
                      // Expand sidebar to show submenus
                      widget.onClose();
                      setState(() {
                        expandedParentIndex = index;
                        selectedParentIndex = index;
                      });
                    }
                  : () {
                      widget.onMenuTap(item.id);
                      setState(() => selectedParentIndex = index);
                    },
              borderRadius: BorderRadius.circular(8),
              child: Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: selectedParentIndex == index
                      ? const Color(0xFFE3530F).withOpacity(0.1)
                      : Colors.transparent,
                ),
                child: Icon(
                  item.icon,
                  color: selectedParentIndex == index
                      ? const Color(0xFFE3530F)
                      : const Color(0xFF757575),
                  size: 24,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: hasSubmenus
                ? () {
                    setState(() {
                      if (isExpanded) {
                        expandedParentIndex = null;
                      } else {
                        expandedParentIndex = index;
                      }
                    });
                  }
                : () {
                    widget.onMenuTap(item.id);
                    setState(() {
                      selectedParentIndex = index;
                      selectedSubmenuIndex = null;
                    });
                  },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: selectedParentIndex == index
                      ? const Color(0xFFE3530F).withOpacity(0.1)
                      : Colors.transparent,
                ),
                child: Row(
                  children: [
                    Icon(
                      item.icon,
                      color: selectedParentIndex == index
                          ? const Color(0xFFE3530F)
                          : const Color(0xFF757575),
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        item.title,
                        style: AppTextStyles.labelLarge.copyWith(
                          color: selectedParentIndex == index
                              ? const Color(0xFFE3530F)
                              : const Color(0xFF1F2937),
                          fontWeight: selectedParentIndex == index
                              ? FontWeight.w700
                              : FontWeight.w400,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (hasSubmenus) ...[
                      const SizedBox(width: 8),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: const Color(0xFFE3530F),
                        size: 20,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
        // Submenus (expanded mode)
        if (hasSubmenus && isExpanded) ...[
          ...List.generate(item.subMenus.length, (subIndex) {
            final submenu = item.subMenus[subIndex];
            final isSubmenuSelected = selectedSubmenuIndex == subIndex;
            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  widget.onMenuTap(submenu.id);
                  setState(() {
                    selectedParentIndex = index;
                    selectedSubmenuIndex = subIndex;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 48,
                    right: 12,
                    top: 4,
                    bottom: 4,
                  ),
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: isSubmenuSelected
                          ? const Color(0xFFE3530F).withOpacity(0.1)
                          : Colors.transparent,
                    ),
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        submenu.subTitle,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isSubmenuSelected
                              ? const Color(0xFFE3530F)
                              : const Color(0xFF6B7280),
                          fontWeight: isSubmenuSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ],
    );
  }
}
