import 'package:flutter/material.dart';
import '../models/navigation_models.dart';
import 'custom_app_bar.dart';
import 'custom_side_menu.dart';

/// Shell layout component that merges AppBar and SideMenu.
///
/// Responsibilities:
/// - Owns collapsed/expanded state
/// - Passes callbacks to AppBar and SideMenu
/// - Arranges AppBar (full-width) + SideMenu overlay
/// - Handles smooth animations
class NavigationShell extends StatefulWidget {
  final List<MenuItem> menuItems;
  final List<AppBarIcon> appBarIcons;
  final String applicationName;
  final String? lastLoginTime;
  final String? ipAddress;
  final Future<void> Function(int id) onMenuTap;
  final Future<void> Function(int iconId) onIconTap;
  final Widget Function(BuildContext context) bodyBuilder;

  const NavigationShell({
    super.key,
    required this.menuItems,
    required this.appBarIcons,
    required this.applicationName,
    required this.onMenuTap,
    required this.onIconTap,
    required this.bodyBuilder,
    this.lastLoginTime,
    this.ipAddress,
  });

  @override
  State<NavigationShell> createState() => _NavigationShellState();
}

class _NavigationShellState extends State<NavigationShell> {
  bool _isSideMenuExpanded = false;

  void _toggleSideMenu() {
    setState(() => _isSideMenuExpanded = !_isSideMenuExpanded);
  }

  void _closeSideMenu() {
    setState(() => _isSideMenuExpanded = false);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      body: Column(
        children: [
          // AppBar (full-width)
          CustomAppBar(
            applicationName: widget.applicationName,
            lastLoginTime: widget.lastLoginTime,
            ipAddress: widget.ipAddress,
            appBarIcons: widget.appBarIcons,
            onIconTap: widget.onIconTap,
            onMenuToggle: _toggleSideMenu,
          ),
          // Body + SideMenu
          Expanded(
            child: isMobile
                ? Stack(
                    children: [
                      // Body content
                      widget.bodyBuilder(context),
                      // Overlay when menu is expanded
                      if (_isSideMenuExpanded)
                        GestureDetector(
                          onTap: _closeSideMenu,
                          child: Container(color: Colors.black26),
                        ),
                      // SideMenu (overlay on mobile)
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 300),
                        left: _isSideMenuExpanded ? 0 : -280,
                        top: 0,
                        bottom: 0,
                        child: CustomSideMenu(
                          menuItems: widget.menuItems,
                          isCollapsed: false,
                          onMenuTap: (id) async {
                            await widget.onMenuTap(id);
                            _closeSideMenu();
                          },
                          onClose: _closeSideMenu,
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      // SideMenu (beside content on desktop)
                      CustomSideMenu(
                        menuItems: widget.menuItems,
                        isCollapsed: !_isSideMenuExpanded,
                        onMenuTap: widget.onMenuTap,
                        onClose: _toggleSideMenu,
                      ),
                      // Body content
                      Expanded(child: widget.bodyBuilder(context)),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
