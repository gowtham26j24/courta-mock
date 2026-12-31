import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/constants/app_spacing.dart';
import '../providers/theme_controller.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';
import '../widgets/stat_card.dart';

/// Primary overview screen showcasing Courta's theme and responsive layout.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onExploreTap,
    required this.onSettingsTap,
    required this.themeController,
  });

  final VoidCallback onExploreTap;
  final VoidCallback onSettingsTap;
  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final sizeClass = Responsive.of(context);

    final metrics = [
      (
        icon: Icons.layers_outlined,
        label: 'Architecture',
        value: 'Clean',
        caption: 'Feature-ready folders',
        color: colors.primary,
      ),
      (
        icon: Icons.devices_outlined,
        label: 'Breakpoint',
        value: switch (sizeClass) {
          ScreenSizeClass.compact => 'Mobile',
          ScreenSizeClass.medium => 'Tablet',
          ScreenSizeClass.expanded => 'Desktop',
        },
        caption: 'Adaptive shell active',
        color: colors.secondary,
      ),
      (
        icon: Icons.palette_outlined,
        label: 'Theme Mode',
        value: switch (themeController.themeMode) {
          ThemeMode.system => 'Auto',
          ThemeMode.light => 'Light',
          ThemeMode.dark => 'Dark',
        },
        caption: 'Material 3 palette',
        color: colors.tertiary,
      ),
      (
        icon: Icons.verified_outlined,
        label: 'Version',
        value: 'v${AppConstants.appVersion}',
        caption: 'Project baseline',
        color: AppColors.success,
      ),
    ];

    final foundations = [
      (
        icon: Icons.folder_copy_outlined,
        title: 'Modular Folder Structure',
        description:
            'Organized layers for core tokens, models, providers, routes, screens, services, theme, utils, and widgets.',
      ),
      (
        icon: Icons.contrast_outlined,
        title: 'Light & Dark Theme',
        description:
            'Cohesive Material 3 design system with custom colors, typography, spacing tokens, and accessible contrast.',
      ),
      (
        icon: Icons.aspect_ratio_outlined,
        title: 'Responsive Design',
        description:
            'Fluid breakpoints switch cleanly between bottom navigation on phones and an adaptive rail on larger displays.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: sizeClass == ScreenSizeClass.compact
            ? Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'C',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  const Text(AppConstants.appName),
                ],
              )
            : const Text('Overview'),
        actions: [
          IconButton(
            tooltip: 'Toggle appearance',
            onPressed: () {
              final next = theme.brightness == Brightness.dark
                  ? ThemeMode.light
                  : ThemeMode.dark;
              themeController.setThemeMode(next);
            },
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroBanner(
                  isDark: isDark,
                  onExploreTap: onExploreTap,
                  onSettingsTap: onSettingsTap,
                ),
                const SizedBox(height: AppSpacing.xxl),
                const SectionHeader(
                  title: 'Workspace snapshot',
                  subtitle: 'Live status of your project configuration',
                ),
                const SizedBox(height: AppSpacing.md),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = Responsive.gridColumns(
                      constraints.maxWidth,
                      compact: 2,
                      medium: 2,
                      expanded: 4,
                    );
                    const gap = AppSpacing.md;
                    final itemWidth =
                        (constraints.maxWidth - (gap * (columns - 1))) / columns;

                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: metrics
                          .map(
                            (m) => SizedBox(
                              width: itemWidth,
                              child: StatCard(
                                icon: m.icon,
                                label: m.label,
                                value: m.value,
                                caption: m.caption,
                                accentColor: m.color,
                              ),
                            ),
                          )
                          .toList(),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.xxl),
                SectionHeader(
                  title: 'Setup foundations',
                  subtitle: 'Ready for upcoming feature modules',
                  actionLabel: 'Explore',
                  onAction: onExploreTap,
                ),
                const SizedBox(height: AppSpacing.md),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = Responsive.gridColumns(
                      constraints.maxWidth,
                      compact: 1,
                      medium: 2,
                      expanded: 3,
                    );
                    const gap = AppSpacing.md;
                    final itemWidth =
                        (constraints.maxWidth - (gap * (columns - 1))) / columns;

                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: foundations
                          .map(
                            (item) => SizedBox(
                              width: itemWidth,
                              child: _FoundationCard(
                                icon: item.icon,
                                title: item.title,
                                description: item.description,
                              ),
                            ),
                          )
                          .toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.isDark,
    required this.onExploreTap,
    required this.onSettingsTap,
  });

  final bool isDark;
  final VoidCallback onExploreTap;
  final VoidCallback onSettingsTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCompact = Responsive.isCompact(context);

    final gradientColors = isDark
        ? const [Color(0xFF1B2E48), Color(0xFF183C44)]
        : const [AppColors.primary, AppColors.secondary];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isCompact ? AppSpacing.lg : AppSpacing.xxl),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xxs + 2,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Text(
              'PROJECT SETUP READY',
              style: theme.textTheme.labelSmall?.copyWith(
                color: Colors.white,
                letterSpacing: 1.0,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Welcome to ${AppConstants.appName}',
            style: (isCompact
                    ? theme.textTheme.headlineMedium
                    : theme.textTheme.displaySmall)
                ?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: AppSpacing.xs),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              'A clean, scalable Flutter foundation engineered with Material 3 theming, modular architecture, and responsive layouts across mobile, tablet, and desktop.',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: Colors.white.withValues(alpha: 0.88),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              FilledButton.icon(
                onPressed: onExploreTap,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primary,
                ),
                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                label: const Text('Explore workspace'),
              ),
              OutlinedButton.icon(
                onPressed: onSettingsTap,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.5)),
                ),
                icon: const Icon(Icons.palette_outlined, size: 18),
                label: const Text('Customize theme'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FoundationCard extends StatelessWidget {
  const _FoundationCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(icon, color: colors.primary, size: 22),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(description, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
