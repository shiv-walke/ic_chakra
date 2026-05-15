import 'package:flutter/material.dart';
import '../widgets/custom_tab_bar.dart';

/// Example page demonstrating the CustomTabBar component.
///
/// Shows various use cases:
/// - Basic tab bar with multiple tabs
/// - Non-scrollable tabs (equal width)
/// - Scrollable tabs for many items
/// - Disabled state
/// - Tab selection and content display
class TabBarExamplesScreen extends StatefulWidget {
  const TabBarExamplesScreen({super.key});

  @override
  State<TabBarExamplesScreen> createState() => _TabBarExamplesScreenState();
}

class _TabBarExamplesScreenState extends State<TabBarExamplesScreen> {
  int _basicTabIndex = 0;
  int _scrollableTabIndex = 0;
  int _contentTabIndex = 0;

  final List<String> _basicTabs = ['Home', 'Profile', 'Settings'];
  final List<String> _scrollableTabs = [
    'Tab 1',
    'Tab 2',
    'Tab 3',
    'Tab 4',
    'Tab 5',
    'Tab 6',
    'Tab 7',
    'Tab 8',
  ];
  final List<String> _contentTabs = ['Overview', 'Details', 'Reviews', 'FAQ'];

  final Map<int, String> _contentMap = {
    0: 'This is the Overview section. Here you can see a summary of all important information.',
    1: 'This is the Details section. Here you can find more detailed information about the product.',
    2: 'This is the Reviews section. Here you can read customer reviews and ratings.',
    3: 'This is the FAQ section. Here you can find frequently asked questions and answers.',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tab Bar Examples'),
        backgroundColor: const Color(0xFFE3530F),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Example 1: Basic Tab Bar
          _buildSection(
            title: '1. Basic Tab Bar (Non-Scrollable)',
            description: 'Fixed width tabs distributed equally',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTabBar(
                  tabs: _basicTabs,
                  selectedIndex: _basicTabIndex,
                  onTabSelected: (index) {
                    setState(() {
                      _basicTabIndex = index;
                    });
                  },
                ),
                const SizedBox(height: 16),
                _buildContentDisplay(
                  'Selected: ${_basicTabs[_basicTabIndex]}',
                  'Tab index: $_basicTabIndex',
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Example 2: Scrollable Tab Bar
          _buildSection(
            title: '2. Scrollable Tab Bar',
            description: 'Multiple tabs with horizontal scroll',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTabBar(
                  tabs: _scrollableTabs,
                  selectedIndex: _scrollableTabIndex,
                  onTabSelected: (index) {
                    setState(() {
                      _scrollableTabIndex = index;
                    });
                  },
                  isScrollable: true,
                ),
                const SizedBox(height: 16),
                _buildContentDisplay(
                  'Selected: ${_scrollableTabs[_scrollableTabIndex]}',
                  'Tab index: $_scrollableTabIndex',
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Example 3: Tab Bar with Content Display
          _buildSection(
            title: '3. Tab Bar with Dynamic Content',
            description: 'Click tabs to switch content sections',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTabBar(
                  tabs: _contentTabs,
                  selectedIndex: _contentTabIndex,
                  onTabSelected: (index) {
                    setState(() {
                      _contentTabIndex = index;
                    });
                  },
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Text(
                    _contentMap[_contentTabIndex] ?? '',
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: 'Mulish',
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Example 4: Disabled Tab Bar
          _buildSection(
            title: '4. Disabled Tab Bar',
            description: 'Tab bar in read-only/disabled state',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTabBar(
                  tabs: ['Option A', 'Option B', 'Option C'],
                  selectedIndex: 1,
                  onTabSelected: (_) {},
                  isDisabled: true,
                ),
                const SizedBox(height: 16),
                _buildContentDisplay(
                  'Tab bar is disabled',
                  'User cannot interact with tabs',
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Example 5: Custom Tab Heights
          // _buildSection(
          //   title: '5. Custom Tab Heights',
          //   description: 'Larger tab bar with thicker indicator',
          //   child: Column(
          //     crossAxisAlignment: CrossAxisAlignment.start,
          //     children: [
          //       CustomTabBar(
          //         tabs: ['Large', 'Tab', 'Bar'],
          //         selectedIndex: 0,
          //         onTabSelected: (index) {
          //           setState(() {
          //             _basicTabIndex = index;
          //           });
          //         },
          //         height: 72,
          //         indicatorHeight: 5,
          //       ),
          //       const SizedBox(height: 16),
          //       _buildContentDisplay(
          //         'Custom height tab bar',
          //         'Height: 72, Indicator: 5',
          //       ),
          //     ],
          //   ),
          // ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String description,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: 'Mulish',
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
            fontFamily: 'Mulish',
          ),
        ),
        const SizedBox(height: 16),
        child,
      ],
    );
  }

  Widget _buildContentDisplay(String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE3530F).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFFE3530F).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Mulish',
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontFamily: 'Mulish',
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
