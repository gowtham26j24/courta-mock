import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../utils/navigation_helpers.dart';
import '../utils/responsive.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';

/// Library view showcasing all Courta categories and interactive activities.
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Learn')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'All categories',
                  subtitle: 'Browse every court literacy topic in Courta',
                ),
                const SizedBox(height: AppSpacing.md),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = Responsive.gridColumns(
                      constraints.maxWidth,
                      compact: 1,
                      medium: 2,
                      expanded: 2,
                    );
                    const gap = AppSpacing.md;
                    final itemWidth =
                        (constraints.maxWidth - (gap * (columns - 1))) /
                            columns;

                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: CourtaData.categories.map((category) {
                        final accent = AppColors.resolveAccent(
                          category.accentColor,
                          theme.brightness,
                        );
                        final count = CourtaData.entriesForCategory(
                          category.id,
                        ).length;

                        return SizedBox(
                          width: itemWidth,
                          child: Card(
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: () => openCategory(context, category),
                              child: Padding(
                                padding: const EdgeInsets.all(AppSpacing.lg),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 44,
                                          height: 44,
                                          decoration: BoxDecoration(
                                            color: accent.withValues(
                                              alpha: 0.14,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              AppRadius.md,
                                            ),
                                          ),
                                          child: Icon(
                                            category.icon,
                                            color: accent,
                                            size: 22,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          '$count topics',
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(color: accent),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: AppSpacing.md),
                                    Text(
                                      category.title,
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: AppSpacing.xxs),
                                    Text(
                                      category.summary,
                                      style: theme.textTheme.bodyMedium,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.xxl),
                const SectionHeader(
                  title: 'Visual guides',
                  subtitle: 'Explore the hierarchy of courts in India',
                ),
                const SizedBox(height: AppSpacing.md),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: colors.primary.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Icon(
                        Icons.account_balance_rounded,
                        color: colors.primary,
                        size: 20,
                      ),
                    ),
                    title: const Text('Indian Court Structure'),
                    subtitle: const Text(
                      'Supreme Court, High Courts, District & Subordinate Courts',
                    ),
                    trailing: Icon(
                      Icons.chevron_right_rounded,
                      color: colors.onSurfaceVariant,
                    ),
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.courtStructure),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                const SectionHeader(
                  title: 'Interactive activities',
                  subtitle: 'Apply your knowledge through practice',
                ),
                const SizedBox(height: AppSpacing.md),
                ...CourtaData.shortcuts
                    .where((s) => s.target.index >= 2)
                    .map((shortcut) {
                  final accent = AppColors.resolveAccent(
                    shortcut.accentColor,
                    theme.brightness,
                  );
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(AppRadius.md),
                          ),
                          child: Icon(shortcut.icon, color: accent, size: 20),
                        ),
                        title: Text(shortcut.title),
                        subtitle: Text(shortcut.subtitle),
                        trailing: Icon(
                          Icons.chevron_right_rounded,
                          color: colors.onSurfaceVariant,
                        ),
                        onTap: () => openShortcut(context, shortcut),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
