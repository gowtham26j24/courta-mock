import 'package:material_ui/material_ui.dart';

/// Data describing a single page inside the Courta onboarding flow.
class OnboardingPageItem {
  const OnboardingPageItem({
    required this.stepLabel,
    required this.title,
    required this.description,
    required this.icon,
    required this.secondaryIcon,
    required this.accentColor,
    required this.highlights,
  });

  final String stepLabel;
  final String title;
  final String description;
  final IconData icon;
  final IconData secondaryIcon;
  final Color accentColor;
  final List<String> highlights;
}
