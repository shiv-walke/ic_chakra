import 'package:flutter/material.dart';
import '../config/colors.dart';
import '../config/text_styles.dart';

/// A reusable TabBar component with dynamic tabs and selection callback.
///
/// Features:
/// - Customizable tab labels via List<String>
/// - Single tab selection with callback
/// - Scrollable tabs support
/// - Disabled state support
/// - Responsive design for mobile, tablet, and web
/// - Integrated with AppColors and AppTextStyles
/// - FlutterFlow compatible
class CustomTabBar extends StatelessWidget {
  /// List of tab labels to display
  final List<String> tabs;

  /// Currently selected tab index (0-based)
  final int selectedIndex;

  /// Callback when a tab is selected
  final ValueChanged<int> onTabSelected;

  /// Whether tabs should be scrollable horizontally
  final bool isScrollable;

  /// Whether the entire tab bar is disabled
  final bool isDisabled;

  /// Optional height of the tab bar
  final double height;

  /// Optional indicator height
  final double indicatorHeight;

  const CustomTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabSelected,
    this.isScrollable = false,
    this.isDisabled = false,
    this.height = 56,
    this.indicatorHeight = 3,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.tabBarColorsFromContext(context);

    return Container(
      height: height,
      color: colors.backgroundColor,
      child: Column(
        children: [
          Expanded(child: _buildTabContent(colors)),
          Divider(height: 1, thickness: 1, color: colors.dividerColor),
        ],
      ),
    );
  }

  Widget _buildTabContent(TabBarColorScheme colors) {
    final tabWidgets = List<Widget>.generate(
      tabs.length,
      (index) => _buildTab(colors, index),
    );

    if (isScrollable) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(children: tabWidgets),
      );
    }

    return Row(
      children: tabWidgets.asMap().entries.map((entry) {
        final tab = entry.value;
        return Expanded(child: tab);
      }).toList(),
    );
  }

  Widget _buildTab(TabBarColorScheme colors, int index) {
    final isSelected = index == selectedIndex;
    final isTabDisabled = isDisabled;

    return GestureDetector(
      onTap: isTabDisabled ? null : () => onTabSelected(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Center(
                child: Text(
                  tabs[index],
                  style: AppTextStyles.tabText.copyWith(
                    color: isTabDisabled
                        ? colors.disabledTabTextColor
                        : (isSelected
                              ? colors.activeTabTextColor
                              : colors.inactiveTabTextColor),
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ),
            // Indicator line at bottom
            if (isSelected && !isTabDisabled)
              Container(height: indicatorHeight, color: colors.indicatorColor),
          ],
        ),
      ),
    );
  }
}
