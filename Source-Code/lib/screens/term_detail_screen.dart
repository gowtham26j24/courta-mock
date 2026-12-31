import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../models/learning_item.dart';
import '../providers/progress_controller.dart';
import '../providers/saved_terms_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/responsive_center.dart';

/// Dedicated full-page detail view for a legal term or guide entry.
class TermDetailScreen extends StatefulWidget {
  const TermDetailScreen({
    super.key,
    required this.entry,
    required this.savedTermsController,
    this.progressController,
  });

  final LearningEntry entry;
  final SavedTermsController savedTermsController;
  final ProgressController? progressController;

  @override
  State<TermDetailScreen> createState() => _TermDetailScreenState();
}

class _TermDetailScreenState extends State<TermDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Automatically mark this topic completed once opened.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.progressController?.markTopicCompleted(widget.entry.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final entry = widget.entry;
    final savedTermsController = widget.savedTermsController;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final category = CourtaData.categoryById(entry.categoryId);
    final accent = AppColors.resolveAccent(
      category.accentColor,
      theme.brightness,
    );

    return ListenableBuilder(
      listenable: savedTermsController,
      builder: (context, _) {
        final isSaved = savedTermsController.isSaved(entry.id);

        Future<void> handleToggleSave() async {
          final nowSaved = await savedTermsController.toggle(entry.id);
          if (!context.mounted) return;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  nowSaved
                      ? 'Saved "${entry.title}" to your library'
                      : 'Removed "${entry.title}" from saved',
                ),
                duration: const Duration(seconds: 2),
              ),
            );
        }

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: 'Back',
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            title: Text(category.title),
            actions: [
              IconButton(
                tooltip: isSaved ? 'Remove from saved' : 'Save term',
                onPressed: handleToggleSave,
                icon: Icon(
                  isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: isSaved ? accent : null,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: ResponsiveCenter(
                maxWidth: 780,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header badge & title
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xxs + 2,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Text(
                        entry.tag.toUpperCase(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: accent,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.9,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      entry.title,
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    // Definition
                    _DetailSectionCard(
                      icon: Icons.menu_book_rounded,
                      title: 'Definition',
                      accentColor: accent,
                      body: entry.description,
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Simple explanation
                    _DetailSectionCard(
                      icon: Icons.psychology_outlined,
                      title: 'Simple Explanation',
                      accentColor: colors.secondary,
                      body:
                          'In everyday language, "${entry.title}" is part of ${category.title.toLowerCase()} and helps make legal proceedings clearer and fairer for everyone involved.',
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Real-life educational example
                    _DetailSectionCard(
                      icon: Icons.lightbulb_outline_rounded,
                      title: 'Real-Life Educational Example',
                      accentColor: AppColors.resolveAccent(
                        AppColors.accent,
                        theme.brightness,
                      ),
                      body: entry.example,
                    ),
                    const SizedBox(height: AppSpacing.xxl),

                    // Bottom Back + Save actions
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => Navigator.of(context).maybePop(),
                            icon: const Icon(Icons.arrow_back_rounded, size: 18),
                            label: const Text('Back'),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: isSaved
                              ? FilledButton.tonalIcon(
                                  onPressed: handleToggleSave,
                                  icon: const Icon(
                                    Icons.bookmark_rounded,
                                    size: 18,
                                  ),
                                  label: const Text('Saved'),
                                )
                              : FilledButton.icon(
                                  onPressed: handleToggleSave,
                                  icon: const Icon(
                                    Icons.bookmark_border_rounded,
                                    size: 18,
                                  ),
                                  label: const Text('Save Term'),
                                ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DetailSectionCard extends StatelessWidget {
  const _DetailSectionCard({
    required this.icon,
    required this.title,
    required this.accentColor,
    required this.body,
  });

  final IconData icon;
  final String title;
  final Color accentColor;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Icon(icon, size: 18, color: accentColor),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(title, style: theme.textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(body, style: theme.textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}
