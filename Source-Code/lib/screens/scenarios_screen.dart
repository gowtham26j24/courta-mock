import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../models/learning_item.dart';
import '../theme/app_colors.dart';
import '../widgets/responsive_center.dart';

/// Interactive courtroom scenarios offering guided decision practice.
class ScenariosScreen extends StatefulWidget {
  const ScenariosScreen({super.key});

  @override
  State<ScenariosScreen> createState() => _ScenariosScreenState();
}

class _ScenariosScreenState extends State<ScenariosScreen> {
  final Map<String, int> _selections = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final successColor = AppColors.resolveAccent(
      AppColors.success,
      theme.brightness,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Case Scenarios')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 820,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose the best next step in each realistic legal situation to see how courts handle it.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.lg),
                ...CourtaData.scenarios.map(
                  (scenario) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                    child: _ScenarioCard(
                      scenario: scenario,
                      selectedIndex: _selections[scenario.id],
                      successColor: successColor,
                      errorColor: colors.error,
                      onSelect: (index) {
                        setState(() => _selections[scenario.id] = index);
                      },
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

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({
    required this.scenario,
    required this.selectedIndex,
    required this.successColor,
    required this.errorColor,
    required this.onSelect,
  });

  final CourtScenario scenario;
  final int? selectedIndex;
  final Color successColor;
  final Color errorColor;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final answered = selectedIndex != null;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.forum_outlined,
                  size: 20,
                  color: colors.secondary,
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    scenario.title,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(scenario.situation, style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.md),
            Text(scenario.question, style: theme.textTheme.titleSmall),
            const SizedBox(height: AppSpacing.sm),
            ...List.generate(scenario.options.length, (index) {
              final isSelected = selectedIndex == index;
              final isBest = index == scenario.bestIndex;

              Color borderColor = colors.outline;
              Color fillColor = colors.outlineVariant.withValues(alpha: 0.35);

              if (answered && isBest) {
                borderColor = successColor;
                fillColor = successColor.withValues(alpha: 0.1);
              } else if (answered && isSelected && !isBest) {
                borderColor = errorColor;
                fillColor = errorColor.withValues(alpha: 0.08);
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: Material(
                  color: fillColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    side: BorderSide(color: borderColor),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => onSelect(index),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm + 2,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              scenario.options[index],
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                          ),
                          if (answered && isBest)
                            Icon(
                              Icons.check_circle_rounded,
                              color: successColor,
                              size: 20,
                            ),
                          if (answered && isSelected && !isBest)
                            Icon(
                              Icons.cancel_rounded,
                              color: errorColor,
                              size: 20,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            if (answered) ...[
              const SizedBox(height: AppSpacing.sm),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: successColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Text(
                  scenario.outcome,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
