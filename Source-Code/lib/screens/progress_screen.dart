import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../providers/progress_controller.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';
import '../widgets/stat_card.dart';

/// Dashboard displaying completed topics, quiz scores, and overall progress.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    super.key,
    required this.progressController,
  });

  final ProgressController progressController;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final totalTopics = CourtaData.entries.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Learning Progress')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: progressController,
          builder: (context, _) {
            final ratio = progressController.completionRatio(totalTopics);
            final percent = (ratio * 100).round();
            final bestQuiz = progressController.bestQuizPercent;
            final recentScores = progressController.quizScores.reversed.toList();

            return SingleChildScrollView(
              child: ResponsiveCenter(
                maxWidth: 860,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Overall progress bar card
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Overall progress',
                                  style: theme.textTheme.titleMedium,
                                ),
                                Text(
                                  '$percent%',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(AppRadius.pill),
                              child: LinearProgressIndicator(
                                value: ratio,
                                minHeight: 10,
                                backgroundColor: colors.outlineVariant,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              '${progressController.completedCount} of $totalTopics topics completed',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    // Summary stats
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final columns = Responsive.gridColumns(
                          constraints.maxWidth,
                          compact: 2,
                          medium: 3,
                          expanded: 3,
                        );
                        const gap = AppSpacing.md;
                        final itemWidth =
                            (constraints.maxWidth - (gap * (columns - 1))) /
                                columns;

                        return Wrap(
                          spacing: gap,
                          runSpacing: gap,
                          children: [
                            SizedBox(
                              width: itemWidth,
                              child: StatCard(
                                icon: Icons.check_circle_outline_rounded,
                                label: 'Completed',
                                value: '${progressController.completedCount}',
                                caption: 'of $totalTopics topics',
                                accentColor: AppColors.resolveAccent(
                                  AppColors.success,
                                  theme.brightness,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: itemWidth,
                              child: StatCard(
                                icon: Icons.emoji_events_outlined,
                                label: 'Best Quiz',
                                value: bestQuiz == null ? '—' : '$bestQuiz%',
                                caption: 'Highest score',
                                accentColor: AppColors.resolveAccent(
                                  AppColors.accent,
                                  theme.brightness,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: itemWidth,
                              child: StatCard(
                                icon: Icons.quiz_outlined,
                                label: 'Quizzes Taken',
                                value: '${progressController.quizzesTaken}',
                                caption: 'Practice runs',
                                accentColor: colors.primary,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.xxl),

                    const SectionHeader(
                      title: 'Category breakdown',
                      subtitle: 'Topics completed in each category',
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ...CourtaData.categories.map((category) {
                      final entries = CourtaData.entriesForCategory(category.id);
                      final done = entries
                          .where((e) => progressController.isCompleted(e.id))
                          .length;
                      final catRatio =
                          entries.isEmpty ? 0.0 : done / entries.length;
                      final accent = AppColors.resolveAccent(
                        category.accentColor,
                        theme.brightness,
                      );

                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(category.icon, color: accent, size: 20),
                                    const SizedBox(width: AppSpacing.sm),
                                    Expanded(
                                      child: Text(
                                        category.title,
                                        style: theme.textTheme.titleSmall,
                                      ),
                                    ),
                                    Text(
                                      '$done / ${entries.length}',
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(color: accent),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(AppRadius.pill),
                                  child: LinearProgressIndicator(
                                    value: catRatio,
                                    minHeight: 6,
                                    backgroundColor: colors.outlineVariant,
                                    valueColor:
                                        AlwaysStoppedAnimation<Color>(accent),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),

                    if (recentScores.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xxl),
                      const SectionHeader(
                        title: 'Recent quiz scores',
                        subtitle: 'Your latest practice quiz results',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ...recentScores.take(5).map((raw) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                          child: Card(
                            child: ListTile(
                              leading: Icon(
                                Icons.quiz_outlined,
                                color: colors.primary,
                              ),
                              title: const Text('Daily Quiz'),
                              trailing: Text(
                                raw,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: colors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
