import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../theme/app_colors.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';

/// Displays the quiz score, question-by-question answers, and explanations.
class QuizResultsScreen extends StatelessWidget {
  const QuizResultsScreen({
    super.key,
    required this.score,
    required this.selectedAnswers,
    required this.onRetry,
  });

  final int score;
  final List<int?> selectedAnswers;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final questions = CourtaData.quizQuestions;
    final total = questions.length;
    final percent = total == 0 ? 0 : ((score / total) * 100).round();
    final passed = score >= (total * 0.6).ceil();
    final successColor = AppColors.resolveAccent(
      AppColors.success,
      theme.brightness,
    );
    final accent = passed ? successColor : colors.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Results')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 780,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Score summary card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      children: [
                        Container(
                          width: 68,
                          height: 68,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            passed
                                ? Icons.emoji_events_rounded
                                : Icons.school_outlined,
                            color: accent,
                            size: 34,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          '$score / $total ($percent%)',
                          style: theme.textTheme.displaySmall?.copyWith(
                            color: accent,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          passed
                              ? 'Great job! Strong legal awareness.'
                              : 'Good practice run — review below!',
                          style: theme.textTheme.titleMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: onRetry,
                                icon: const Icon(Icons.refresh_rounded, size: 18),
                                label: const Text('Retry Quiz'),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: FilledButton.icon(
                                onPressed: () =>
                                    Navigator.of(context).maybePop(),
                                icon: const Icon(
                                  Icons.arrow_back_rounded,
                                  size: 18,
                                ),
                                label: const Text('Back to Practice'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),

                const SectionHeader(
                  title: 'Answer review',
                  subtitle: 'Correct answers and plain-language explanations',
                ),
                const SizedBox(height: AppSpacing.md),

                ...List.generate(total, (index) {
                  final question = questions[index];
                  final userIndex = index < selectedAnswers.length
                      ? selectedAnswers[index]
                      : null;
                  final isCorrect = userIndex == question.correctIndex;
                  final statusColor = isCorrect ? successColor : colors.error;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  isCorrect
                                      ? Icons.check_circle_rounded
                                      : Icons.cancel_rounded,
                                  color: statusColor,
                                  size: 20,
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                Text(
                                  'Question ${index + 1}',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: statusColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              question.prompt,
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            if (!isCorrect && userIndex != null) ...[
                              Text(
                                'Your answer: ${question.options[userIndex]}',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.error,
                                ),
                              ),
                              const SizedBox(height: 2),
                            ],
                            Text(
                              'Correct answer: ${question.options[question.correctIndex]}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: successColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(AppSpacing.md),
                              decoration: BoxDecoration(
                                color: colors.outlineVariant
                                    .withValues(alpha: 0.65),
                                borderRadius:
                                    BorderRadius.circular(AppRadius.md),
                              ),
                              child: Text(
                                question.explanation,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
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
