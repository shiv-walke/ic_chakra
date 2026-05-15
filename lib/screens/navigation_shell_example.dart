import 'package:flutter/material.dart';
import '../models/navigation_models.dart';
import '../widgets/navigation_shell.dart';

class NavigationShellExampleScreen extends StatefulWidget {
  const NavigationShellExampleScreen({super.key});

  @override
  State<NavigationShellExampleScreen> createState() =>
      _NavigationShellExampleScreenState();
}

class _NavigationShellExampleScreenState
    extends State<NavigationShellExampleScreen> {
  String _lastAction = 'Dashboard selected';

  // Define menu structure
  final List<MenuItem> menuItems = [
    MenuItem(id: 1, title: 'Dashboard', icon: Icons.dashboard, subMenus: []),
    MenuItem(
      id: 2,
      title: 'Accounts',
      icon: Icons.account_balance,
      subMenus: [
        SubMenuItem(id: 201, subTitle: 'Savings'),
        SubMenuItem(id: 202, subTitle: 'Current'),
        SubMenuItem(id: 203, subTitle: 'NRE'),
      ],
    ),
    MenuItem(
      id: 3,
      title: 'Transfers',
      icon: Icons.compare_arrows,
      subMenus: [
        SubMenuItem(id: 301, subTitle: 'NEFT'),
        SubMenuItem(id: 302, subTitle: 'RTGS'),
        SubMenuItem(id: 303, subTitle: 'IMPS'),
      ],
    ),
    MenuItem(
      id: 4,
      title: 'Investments',
      icon: Icons.trending_up,
      subMenus: [
        SubMenuItem(id: 401, subTitle: 'Mutual Funds'),
        SubMenuItem(id: 402, subTitle: 'Stocks'),
        SubMenuItem(id: 403, subTitle: 'Bonds'),
      ],
    ),
    MenuItem(id: 5, title: 'Settings', icon: Icons.settings, subMenus: []),
  ];

  // Define AppBar icons
  final List<AppBarIcon> appBarIcons = [
    AppBarIcon(id: 1001, icon: Icons.notifications),
    AppBarIcon(id: 1002, icon: Icons.mail),
    AppBarIcon(id: 1003, icon: Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return NavigationShell(
      applicationName: 'ICICI Chakra',
      lastLoginTime: 'Last login: Today 02:30 PM',
      ipAddress: '10.0.0.50',
      menuItems: menuItems,
      appBarIcons: appBarIcons,
      onMenuTap: (id) async {
        await Future.delayed(const Duration(milliseconds: 300));
        setState(() {
          // _selectedMenuId = id; // Removed unused field assignment
          _lastAction = _getMenuTitle(id);
        });
      },
      onIconTap: (iconId) async {
        await Future.delayed(const Duration(milliseconds: 300));
        setState(() {
          _lastAction = _getIconAction(iconId);
        });
      },
      bodyBuilder: (context) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Navigation Shell Example',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontFamily: 'Mulish',
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue[300]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Last Action:',
                      style: Theme.of(
                        context,
                      ).textTheme.labelLarge?.copyWith(fontFamily: 'Mulish'),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _lastAction,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontFamily: 'Mulish',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'How It Works:',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontFamily: 'Mulish',
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _buildBullet('1. Click hamburger icon to toggle sidebar'),
              _buildBullet('2. Click menu items to navigate (submenu support)'),
              _buildBullet('3. Click icons in AppBar to perform actions'),
              _buildBullet('4. On mobile, sidebar auto-closes after selection'),
              const SizedBox(height: 32),
              Text(
                'Component Features:',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontFamily: 'Mulish',
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _buildBullet('AppBar: Logo, app name, last login, dynamic icons'),
              _buildBullet(
                'SideMenu: Collapsible, submenu support, hover states',
              ),
              _buildBullet(
                'Shell: Merges AppBar + SideMenu, responsive layout',
              ),
              _buildBullet('Models: AppBarIcon, MenuItem, SubMenuItem'),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green[300]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Try It Out:',
                      style: Theme.of(
                        context,
                      ).textTheme.labelLarge?.copyWith(fontFamily: 'Mulish'),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Resize browser window to see responsive behavior.\nOn mobile, sidebar slides as overlay.',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(fontFamily: 'Mulish'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(fontFamily: 'Mulish', fontSize: 16),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontFamily: 'Mulish', fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  String _getMenuTitle(int id) {
    for (final item in menuItems) {
      if (item.id == id) return '${item.title} selected';
      for (final submenu in item.subMenus) {
        if (submenu.id == id) {
          return '${item.title} > ${submenu.subTitle} selected';
        }
      }
    }
    return 'Menu item $id selected';
  }

  String _getIconAction(int iconId) {
    return switch (iconId) {
      1001 => 'Notifications clicked',
      1002 => 'Mail clicked',
      1003 => 'Profile clicked',
      _ => 'Icon $iconId clicked',
    };
  }
}
