import 'package:flutter/material.dart';

/// Model for AppBar icons.
class AppBarIcon {
  final int id;
  final IconData icon;

  AppBarIcon({required this.id, required this.icon});
}

/// Model for side menu items.
class MenuItem {
  final String title;
  final IconData icon;
  final int id;
  final List<SubMenuItem> subMenus;

  MenuItem({
    required this.title,
    required this.icon,
    required this.id,
    this.subMenus = const [],
  });
}

/// Model for sub-menu items.
class SubMenuItem {
  final String subTitle;
  final int id;

  SubMenuItem({required this.subTitle, required this.id});
}
