import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../providers/progress_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/responsive_center.dart';
import 'quiz_results_screen.dart';

/// Interactive multiple-choice quiz reinforcing court terms and awareness.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, this.progressController});

  final ProgressController? progressController;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _questionIndex = 0;
  int? _selectedOption;
  bool _isSubmitted = false;
  int _score = 0;
  bool _finished = false;
  final List<int?> _selectedAnswers = [];

  void _selectOption(int index) {
    if (_isSubmitted) return;
    setState(() => _selectedOption = index);
  }

  void _submitAnswer() {
    if (_selectedOption == null || _isSubmitted) return;
    final question = CourtaData.quizQuestions[_questionIndex];
    setState(() {
      _isSubmitted = true;
      _selectedAnswers.add(_selectedOption);
      if (_selectedOption == question.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_questionIndex + 1 >= CourtaData.quizQuestions.length) {
      widget.progressController?.recordQuizScore(
        _score,
        CourtaData.quizQuestions.length,
      );
      setState(() => _finished = true);
      return;
    }
    setState(() {
      _questionIndex++;
      _selectedOption = null;
      _isSubmitted = false;
    });
  }

  void _restart() {
    setState(() {
      _questionIndex = 0;
      _selectedOption = null;
      _isSubmitted = false;
      _score = 0;
      _finished = false;
      _selectedAnswers.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final total = CourtaData.quizQuestions.length;

    if (_finished) {
      return QuizResultsScreen(
        score: _score,
        selectedAnswers: _selectedAnswers,
        onRetry: _restart,
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Quiz')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 720,
            child: _buildQuestionView(context, theme, colors, total),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionView(
    BuildContext context,
    ThemeData theme,
    ColorScheme colors,
    int total,
  ) {
    final question = CourtaData.quizQuestions[_questionIndex];
    final progress = (_questionIndex + (_isSubmitted ? 1 : 0)) / total;
    final successColor = AppColors.resolveAccent(
      AppColors.success,
      theme.brightness,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Question ${_questionIndex + 1} of $total',
              style: theme.textTheme.labelLarge?.copyWith(
                color: colors.primary,
              ),
            ),
            Text(
              'Score: $_score',
              style: theme.textTheme.labelLarge?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: colors.outlineVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Text(
              question.prompt,
              style: theme.textTheme.headlineSmall,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        ...List.generate(question.options.length, (index) {
          final option = question.options[index];
          final isSelected = _selectedOption == index;
          final isCorrect = index == question.correctIndex;

          Color borderColor = colors.outline;
          Color bgColor = colors.surface;
          IconData? trailingIcon;
          Color? trailingColor;

          if (_isSubmitted) {
            if (isCorrect) {
              borderColor = successColor;
              bgColor = successColor.withValues(alpha: 0.1);
              trailingIcon = Icons.check_circle_rounded;
              trailingColor = successColor;
            } else if (isSelected) {
              borderColor = colors.error;
              bgColor = colors.error.withValues(alpha: 0.08);
              trailingIcon = Icons.cancel_rounded;
              trailingColor = colors.error;
            }
          } else if (isSelected) {
            borderColor = colors.primary;
            bgColor = colors.primary.withValues(alpha: 0.08);
            trailingIcon = Icons.radio_button_checked_rounded;
            trailingColor = colors.primary;
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Material(
              color: bgColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                side: BorderSide(
                  color: borderColor,
                  width: (isSelected || (_isSubmitted && isCorrect)) ? 1.6 : 1.0,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => _selectOption(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.md,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(option, style: theme.textTheme.bodyLarge),
                      ),
                      if (trailingIcon != null)
                        Icon(trailingIcon, color: trailingColor),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        if (!_isSubmitted) ...[
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _selectedOption != null ? _submitAnswer : null,
              child: const Text('Submit Answer'),
            ),
          ),
        ] else ...[
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    _selectedOption == question.correctIndex
                        ? Icons.lightbulb_rounded
                        : Icons.info_outline_rounded,
                    color: _selectedOption == question.correctIndex
                        ? successColor
                        : colors.primary,
                    size: 20,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      question.explanation,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _nextQuestion,
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: Text(
                _questionIndex + 1 >= total ? 'View results' : 'Next question',
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _QuizResultCard extends StatelessWidget {
  const _QuizResultCard({
    required this.score,
    required this.total,
    required this.onRetry,
    required this.onDone,
  });

  final int score;
  final int total;
  final VoidCallback onRetry;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final passed = score >= (total * 0.6).ceil();
    final accent = passed
        ? AppColors.resolveAccent(AppColors.success, theme.brightness)
        : colors.primary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.xxxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(
                passed ? Icons.emoji_events_rounded : Icons.refresh_rounded,
                color: accent,
                size: 36,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              '$score / $total',
              style: theme.textTheme.displaySmall?.copyWith(color: accent),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              passed ? 'Great legal awareness!' : 'Good practice run',
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              passed
                  ? 'You have a solid grasp of these essential court concepts.'
                  : 'Review the glossary and try again to strengthen your score.',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xl),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              alignment: WrapAlignment.center,
              children: [
                OutlinedButton(
                  onPressed: onRetry,
                  child: const Text('Try again'),
                ),
                FilledButton(
                  onPressed: onDone,
                  child: const Text('Back to Home'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
