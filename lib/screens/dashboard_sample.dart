import 'package:flutter/material.dart';
import '../models/navigation_models.dart';
import '../widgets/navigation_shell.dart';

/// Dashboard sample screen demonstrating the Navigation Shell in a real-world scenario.
class DashboardSampleScreen extends StatefulWidget {
  const DashboardSampleScreen({super.key});

  @override
  State<DashboardSampleScreen> createState() => _DashboardSampleScreenState();
}

class _DashboardSampleScreenState extends State<DashboardSampleScreen> {
  String _currentPage = 'Dashboard';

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

  final List<AppBarIcon> appBarIcons = [
    AppBarIcon(id: 1001, icon: Icons.notifications),
    AppBarIcon(id: 1002, icon: Icons.mail),
    AppBarIcon(id: 1003, icon: Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return NavigationShell(
      applicationName: 'ICICI Banking',
      lastLoginTime: 'Last login: 18 Dec 2025, 2:30 PM',
      ipAddress: '192.168.1.100',
      menuItems: menuItems,
      appBarIcons: appBarIcons,
      onMenuTap: (id) async {
        await Future.delayed(const Duration(milliseconds: 200));
        setState(() {
          _currentPage = _getPageTitle(id);
        });
      },
      onIconTap: (iconId) async {
        await Future.delayed(const Duration(milliseconds: 200));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_getIconLabel(iconId)),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      bodyBuilder: (context) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _currentPage,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontFamily: 'Mulish',
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              if (_currentPage == 'Dashboard') ...[
                _buildDashboard(context),
              ] else if (_currentPage.contains('Savings') ||
                  _currentPage.contains('Current') ||
                  _currentPage.contains('NRE')) ...[
                _buildAccountDetail(context, _currentPage),
              ] else if (_currentPage.contains('NEFT') ||
                  _currentPage.contains('RTGS') ||
                  _currentPage.contains('IMPS')) ...[
                _buildTransferDetail(context, _currentPage),
              ] else if (_currentPage.contains('Mutual Funds') ||
                  _currentPage.contains('Stocks') ||
                  _currentPage.contains('Bonds')) ...[
                _buildInvestmentDetail(context, _currentPage),
              ] else if (_currentPage == 'Settings') ...[
                _buildSettings(context),
              ] else ...[
                Center(
                  child: Text(
                    'Welcome to $_currentPage',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildDashboard(BuildContext context) {
    return Column(
      children: [
        GridView.count(
          crossAxisCount: 2,
          childAspectRatio: 1.5,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          children: [
            _buildCard(context, 'Total Balance', '₹5,34,890.50', Colors.green),
            _buildCard(context, 'Savings Account', '₹2,10,500.00', Colors.blue),
            _buildCard(context, 'Investments', '₹2,50,000.00', Colors.orange),
            _buildCard(context, 'Loans', '₹50,000.00', Colors.red),
          ],
        ),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recent Transactions',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontFamily: 'Mulish',
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _buildTransaction(
                'Online Shopping',
                '- ₹2,500',
                'Today',
                Colors.red,
              ),
              const Divider(),
              _buildTransaction(
                'Salary Credit',
                '+ ₹50,000',
                '15 Dec',
                Colors.green,
              ),
              const Divider(),
              _buildTransaction(
                'Utilities Payment',
                '- ₹5,000',
                '14 Dec',
                Colors.red,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCard(
    BuildContext context,
    String title,
    String value,
    Color color,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontFamily: 'Mulish',
              color: Colors.grey[700],
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFamily: 'Mulish',
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransaction(
    String title,
    String amount,
    String date,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Mulish',
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                date,
                style: const TextStyle(
                  fontFamily: 'Mulish',
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          Text(
            amount,
            style: TextStyle(
              fontFamily: 'Mulish',
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountDetail(BuildContext context, String accountType) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$accountType Account Details',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFamily: 'Mulish',
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildDetailRow('Account Number', 'XXXX-XXXX-XXXX-1234'),
          _buildDetailRow('Account Type', accountType),
          _buildDetailRow(
            'Balance',
            '₹${(50000 + accountType.hashCode % 100000).toString()}',
          ),
          _buildDetailRow('Last Updated', 'Today, 2:30 PM'),
        ],
      ),
    );
  }

  Widget _buildTransferDetail(BuildContext context, String transferType) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Make a $transferType Transfer',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFamily: 'Mulish',
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              labelText: 'Recipient Account',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              filled: true,
              fillColor: Colors.grey[100],
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(
              labelText: 'Amount',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              filled: true,
              fillColor: Colors.grey[100],
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$transferType transfer initiated'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE3530F),
              minimumSize: const Size(double.infinity, 48),
            ),
            child: const Text(
              'Initiate Transfer',
              style: TextStyle(fontFamily: 'Mulish'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvestmentDetail(BuildContext context, String investmentType) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$investmentType Portfolio',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFamily: 'Mulish',
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildDetailRow('Current Value', '₹2,50,000'),
          _buildDetailRow('Gain/Loss', '+₹15,000 (+6%)'),
          _buildDetailRow('1-Year Return', '+12.5%'),
          _buildDetailRow('Last Rebalanced', '30 Nov 2025'),
        ],
      ),
    );
  }

  Widget _buildSettings(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: const Icon(Icons.person, color: Color(0xFFE3530F)),
          title: const Text(
            'Profile Settings',
            style: TextStyle(fontFamily: 'Mulish', fontWeight: FontWeight.w600),
          ),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.security, color: Color(0xFFE3530F)),
          title: const Text(
            'Security & Privacy',
            style: TextStyle(fontFamily: 'Mulish', fontWeight: FontWeight.w600),
          ),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.notifications, color: Color(0xFFE3530F)),
          title: const Text(
            'Notifications',
            style: TextStyle(fontFamily: 'Mulish', fontWeight: FontWeight.w600),
          ),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.help, color: Color(0xFFE3530F)),
          title: const Text(
            'Help & Support',
            style: TextStyle(fontFamily: 'Mulish', fontWeight: FontWeight.w600),
          ),
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontFamily: 'Mulish', color: Colors.grey),
          ),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Mulish',
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _getPageTitle(int id) {
    for (final item in menuItems) {
      if (item.id == id) return item.title;
      for (final submenu in item.subMenus) {
        if (submenu.id == id) return '${item.title} > ${submenu.subTitle}';
      }
    }
    return 'Page $id';
  }

  String _getIconLabel(int iconId) {
    return switch (iconId) {
      1001 => 'You have 3 new notifications',
      1002 => 'You have 2 unread messages',
      1003 => 'Profile page opened',
      _ => 'Icon $iconId tapped',
    };
  }
}
