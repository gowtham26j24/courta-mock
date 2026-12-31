import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/constants/app_spacing.dart';
import '../providers/theme_controller.dart';
import '../routes/app_routes.dart';
import '../utils/responsive.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';

/// Appearance, responsive diagnostics, and about information for Courta.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.themeController});

  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final width = MediaQuery.sizeOf(context).width.round();
    final sizeClass = Responsive.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 820,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'Appearance',
                  subtitle: 'Switch between system, light, and dark themes',
                ),
                const SizedBox(height: AppSpacing.md),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.palette_outlined, color: colors.primary),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Theme mode',
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  Text(
                                    'Current: ${themeController.modeLabel}',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        SizedBox(
                          width: double.infinity,
                          child: SegmentedButton<ThemeMode>(
                            showSelectedIcon: false,
                            segments: const [
                              ButtonSegment(
                                value: ThemeMode.system,
                                icon: Icon(Icons.brightness_auto_outlined),
                                label: Text('System'),
                              ),
                              ButtonSegment(
                                value: ThemeMode.light,
                                icon: Icon(Icons.light_mode_outlined),
                                label: Text('Light'),
                              ),
                              ButtonSegment(
                                value: ThemeMode.dark,
                                icon: Icon(Icons.dark_mode_outlined),
                                label: Text('Dark'),
                              ),
                            ],
                            selected: {themeController.themeMode},
                            onSelectionChanged: (selection) {
                              themeController.setThemeMode(selection.first);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                const SectionHeader(
                  title: 'Layout & info',
                  subtitle: 'Responsive breakpoint and build metadata',
                ),
                const SizedBox(height: AppSpacing.md),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.devices_outlined, color: colors.secondary),
                        title: const Text('Active breakpoint'),
                        subtitle: Text('Viewport width: ${width}dp'),
                        trailing: Chip(
                          label: Text(
                            switch (sizeClass) {
                              ScreenSizeClass.compact => 'Compact',
                              ScreenSizeClass.medium => 'Medium',
                              ScreenSizeClass.expanded => 'Expanded',
                            },
                          ),
                        ),
                      ),
                      const Divider(),
                      ListTile(
                        leading: Icon(
                          Icons.insights_outlined,
                          color: colors.primary,
                        ),
                        title: const Text('Learning progress'),
                        subtitle: const Text(
                          'View completed topics, quiz scores & stats',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.progress),
                      ),
                      const Divider(),
                      ListTile(
                        leading: Icon(
                          Icons.school_outlined,
                          color: colors.tertiary,
                        ),
                        title: const Text('Replay onboarding'),
                        subtitle: const Text(
                          'Review court terms, legal awareness & activities',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.onboarding),
                      ),
                      const Divider(),
                      ListTile(
                        leading: Icon(Icons.info_outline, color: colors.primary),
                        title: const Text(AppConstants.appName),
                        subtitle: const Text(AppConstants.appTagline),
                        trailing: Text(
                          'v${AppConstants.appVersion}',
                          style: theme.textTheme.labelMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
