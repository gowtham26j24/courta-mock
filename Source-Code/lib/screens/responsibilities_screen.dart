import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../utils/navigation_helpers.dart';
import '../utils/responsive.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';

/// Educational page explaining citizen and basic courtroom responsibilities.
class ResponsibilitiesScreen extends StatelessWidget {
  const ResponsibilitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final accent = AppColors.resolveAccent(
      AppColors.accent,
      theme.brightness,
    );
    final items = CourtaData.entriesForCategory(CourtaData.responsibilitiesId);

    return Scaffold(
      appBar: AppBar(title: const Text('Responsibilities')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 920,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(AppRadius.md),
                          ),
                          child: Icon(
                            Icons.handshake_outlined,
                            color: accent,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Citizen & Courtroom Duties',
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: AppSpacing.xxs),
                              Text(
                                'Fair justice depends on both legal rights and everyday civic responsibilities inside and outside the courtroom.',
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                const SectionHeader(
                  title: 'Key responsibilities',
                  subtitle: 'Tap any topic to read its full explanation and example',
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
                      children: items.map((entry) {
                        return SizedBox(
                          width: itemWidth,
                          child: Card(
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: () => openTermDetail(context, entry),
                              child: Padding(
                                padding: const EdgeInsets.all(AppSpacing.lg),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: AppSpacing.sm,
                                            vertical: AppSpacing.xxs,
                                          ),
                                          decoration: BoxDecoration(
                                            color: accent.withValues(
                                              alpha: 0.12,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              AppRadius.pill,
                                            ),
                                          ),
                                          child: Text(
                                            entry.tag,
                                            style: theme.textTheme.labelSmall
                                                ?.copyWith(color: accent),
                                          ),
                                        ),
                                        const Spacer(),
                                        Icon(
                                          Icons.arrow_forward_rounded,
                                          size: 18,
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: AppSpacing.md),
                                    Text(
                                      entry.title,
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: AppSpacing.xs),
                                    Text(
                                      entry.description,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                    const SizedBox(height: AppSpacing.md),
                                    Text(
                                      'Tap to read more',
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(color: accent),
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
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Practice real-world situations',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Explore guided case scenarios showing how citizen responsibilities apply in everyday life.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        FilledButton.icon(
                          onPressed: () => Navigator.of(context)
                              .pushNamed(AppRoutes.scenarios),
                          icon: const Icon(Icons.forum_outlined, size: 18),
                          label: const Text('Open Case Scenarios'),
                        ),
                      ],
                    ),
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
