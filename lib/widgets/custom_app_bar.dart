import 'package:flutter/material.dart';
import '../models/navigation_models.dart';
import '../config/text_styles.dart';

/// Reusable AppBar component for navigation.
///
/// Features:
/// - Hamburger menu toggle
/// - Application name
/// - Optional last login time and IP address
/// - Dynamic icon buttons
/// - Custom logo and background image
class CustomAppBar extends StatelessWidget {
  final String applicationName;
  final String? lastLoginTime;
  final String? ipAddress;
  final List<AppBarIcon> appBarIcons;
  final Future<void> Function(int iconId) onIconTap;
  final VoidCallback onMenuToggle;

  const CustomAppBar({
    super.key,
    required this.applicationName,
    required this.appBarIcons,
    required this.onIconTap,
    required this.onMenuToggle,
    this.lastLoginTime,
    this.ipAddress,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      height: 64,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE3530F), Color(0xFFFF6B35)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        image: const DecorationImage(
          image: AssetImage('assets/images/top-bar.jpg', package: 'chakra'),
          fit: BoxFit.cover,
          onError: null,
        ),
      ),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onMenuToggle,
              borderRadius: BorderRadius.circular(8),
              child: const Icon(Icons.menu, color: Colors.white, size: 28),
            ),
          ),
        ),
        title: Row(
          children: [
            // Logo - Different for mobile vs desktop
            Image.asset(
              isMobile
                  ? 'assets/images/iimage.png'
                  : 'assets/images/ICICI_HeaderLogo.png',
              package: 'chakra',
              height: 40,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 40,
                width: 120,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Center(
                  child: Text(
                    'ICICI',
                    style: TextStyle(
                      color: Color(0xFFE3530F),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Application name
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  applicationName,
                  style: AppTextStyles.labelLarge.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
        actions: [
          // IP Address - Desktop only
          if (!isMobile && ipAddress != null && ipAddress!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Text(
                  'IP: $ipAddress',
                  style: AppTextStyles.bodySmall.copyWith(color: Colors.white),
                ),
              ),
            ),
          // Last login time - Desktop only
          if (!isMobile && lastLoginTime != null && lastLoginTime!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Text(
                  lastLoginTime!,
                  style: AppTextStyles.bodySmall.copyWith(color: Colors.white),
                ),
              ),
            ),
          // Dynamic icons
          ...List.generate(
            appBarIcons.length,
            (index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onIconTap(appBarIcons[index].id),
                  borderRadius: BorderRadius.circular(8),
                  child: Icon(
                    appBarIcons[index].icon,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}
