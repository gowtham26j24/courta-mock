import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../models/learning_item.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../utils/navigation_helpers.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';

/// Practice tab offering interactive quizzes and guided courtroom scenarios.
class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final practiceShortcuts = CourtaData.shortcuts
        .where(
          (s) =>
              s.target == ShortcutTarget.quiz ||
              s.target == ShortcutTarget.scenarios,
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Practice')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 860,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'Test your knowledge',
                  subtitle:
                      'Build confidence with quick quizzes and realistic case scenarios',
                ),
                const SizedBox(height: AppSpacing.md),
                ...practiceShortcuts.map((shortcut) {
                  final accent = AppColors.resolveAccent(
                    shortcut.accentColor,
                    theme.brightness,
                  );
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => openShortcut(context, shortcut),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Row(
                            children: [
                              Container(
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(
                                  color: accent.withValues(alpha: 0.14),
                                  borderRadius:
                                      BorderRadius.circular(AppRadius.md),
                                ),
                                child: Icon(
                                  shortcut.icon,
                                  color: accent,
                                  size: 26,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            shortcut.title,
                                            style: theme.textTheme.titleMedium,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: AppSpacing.sm,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: colors.outlineVariant,
                                            borderRadius: BorderRadius.circular(
                                              AppRadius.pill,
                                            ),
                                          ),
                                          child: Text(
                                            shortcut.durationLabel,
                                            style: theme.textTheme.labelSmall,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: AppSpacing.xxs),
                                    Text(
                                      shortcut.subtitle,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppSpacing.xs),
                              Icon(
                                Icons.chevron_right_rounded,
                                color: colors.onSurfaceVariant,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: AppSpacing.lg),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.bolt_rounded,
                              color: AppColors.resolveAccent(
                                AppColors.accent,
                                theme.brightness,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              'Quick start',
                              style: theme.textTheme.titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Jump straight into a 5-question checkup covering court terms, jurisdiction, and burden of proof.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        FilledButton.icon(
                          onPressed: () =>
                              Navigator.of(context).pushNamed(AppRoutes.quiz),
                          icon: const Icon(Icons.play_arrow_rounded),
                          label: const Text('Start Daily Quiz'),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        OutlinedButton.icon(
                          onPressed: () => Navigator.of(context)
                              .pushNamed(AppRoutes.realLifeExamples),
                          icon: const Icon(Icons.lightbulb_outline_rounded),
                          label: const Text('Real-Life Examples'),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        OutlinedButton.icon(
                          onPressed: () => Navigator.of(context)
                              .pushNamed(AppRoutes.flashcards),
                          icon: const Icon(Icons.style_outlined),
                          label: const Text('Flashcards'),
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
