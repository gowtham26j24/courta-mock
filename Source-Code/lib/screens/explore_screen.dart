import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../utils/responsive.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';

/// Placeholder workspace screen showcasing the modular structure.
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = [
      (
        icon: Icons.architecture_outlined,
        folder: 'lib/core/',
        title: 'Core Constants',
        summary: 'Shared app metadata, storage keys, spacing, and corner radius tokens.',
      ),
      (
        icon: Icons.data_object_outlined,
        folder: 'lib/models/',
        title: 'Data Models',
        summary: 'Typed domain objects ready to expand as features are introduced.',
      ),
      (
        icon: Icons.sync_alt_outlined,
        folder: 'lib/providers/',
        title: 'State Controllers',
        summary: 'Lightweight ChangeNotifier controllers managing reactive app state.',
      ),
      (
        icon: Icons.storage_outlined,
        folder: 'lib/services/',
        title: 'Services',
        summary: 'Local persistence and platform integrations isolated from UI code.',
      ),
      (
        icon: Icons.palette_outlined,
        folder: 'lib/theme/',
        title: 'Design System',
        summary: 'Light and dark Material 3 themes, brand colors, and typography.',
      ),
      (
        icon: Icons.widgets_outlined,
        folder: 'lib/widgets/',
        title: 'Shared Widgets',
        summary: 'Reusable responsive containers, cards, headers, and empty states.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Explore')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'Project modules',
                  subtitle: 'Clean architecture layers prepared inside Source-Code/lib',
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
                      children: modules
                          .map(
                            (m) => SizedBox(
                              width: itemWidth,
                              child: _ModuleCard(
                                icon: m.icon,
                                folder: m.folder,
                                title: m.title,
                                summary: m.summary,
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

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    required this.icon,
    required this.folder,
    required this.title,
    required this.summary,
  });

  final IconData icon;
  final String folder;
  final String title;
  final String summary;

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
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: colors.secondary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Icon(icon, color: colors.secondary, size: 20),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xxs + 1,
                    ),
                    decoration: BoxDecoration(
                      color: colors.outlineVariant,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Text(
                      folder,
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontFamily: 'monospace',
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(summary, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
