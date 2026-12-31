import 'package:material_ui/material_ui.dart';

/// Metadata describing a primary navigation destination in the adaptive shell.
class NavDestinationItem {
  const NavDestinationItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.tooltip,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String tooltip;
}
