import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../theme/app_colors.dart';
import '../widgets/responsive_center.dart';

class _ProcedureStep {
  const _ProcedureStep({
    required this.number,
    required this.title,
    required this.shortTitle,
    required this.summary,
    required this.whatHappens,
    required this.tip,
    required this.icon,
  });

  final int number;
  final String title;
  final String shortTitle;
  final String summary;
  final List<String> whatHappens;
  final String tip;
  final IconData icon;
}

/// Beginner-friendly step-by-step guide explaining basic court procedures.
class CourtProcedureScreen extends StatefulWidget {
  const CourtProcedureScreen({super.key});

  @override
  State<CourtProcedureScreen> createState() => _CourtProcedureScreenState();
}

class _CourtProcedureScreenState extends State<CourtProcedureScreen> {
  int _currentStep = 0;

  static const List<_ProcedureStep> _steps = [
    _ProcedureStep(
      number: 1,
      title: 'Filing & Official Notice',
      shortTitle: 'Filing',
      summary:
          'A case starts when a written complaint or petition is submitted to the right court and the other side receives official notice.',
      whatHappens: [
        'The claimant files a formal document explaining the issue and what remedy they seek.',
        'The court clerk assigns a case number and schedules a first date.',
        'Official notice (or summons) is sent to the opposing party.',
      ],
      tip:
          'Always check the case number, court address, and response deadline printed on any official notice.',
      icon: Icons.description_outlined,
    ),
    _ProcedureStep(
      number: 2,
      title: 'Written Response',
      shortTitle: 'Response',
      summary:
          'The responding party reads the claim and submits their written answer explaining their side of the facts.',
      whatHappens: [
        'The defendant or respondent reviews the allegations and attached documents.',
        'A written reply is filed admitting, denying, or explaining each point.',
        'Both sides receive copies so the dispute is clear before hearings begin.',
      ],
      tip:
          'Organize receipts, agreements, and dated messages early to support every statement in your reply.',
      icon: Icons.reply_all_outlined,
    ),
    _ProcedureStep(
      number: 3,
      title: 'Evidence & Hearings',
      shortTitle: 'Evidence',
      summary:
          'Both sides present documents, witness testimony, and facts in front of the judge to establish what happened.',
      whatHappens: [
        'Documents, contracts, and photos are submitted as formal exhibits.',
        'Witnesses answer questions truthfully under oath.',
        'The opposing side may ask follow-up questions during cross-examination.',
      ],
      tip:
          'Speak calmly, stick to facts you know directly, and avoid guessing details you do not remember.',
      icon: Icons.fact_check_outlined,
    ),
    _ProcedureStep(
      number: 4,
      title: 'Arguments & Judgment',
      shortTitle: 'Judgment',
      summary:
          'After reviewing all evidence and final arguments, the judge delivers a reasoned decision or order.',
      whatHappens: [
        'Lawyers or parties summarize the main points and relevant laws.',
        'The court considers fairness, evidence, and legal standards.',
        'A written judgment or order is pronounced and added to the court record.',
      ],
      tip:
          'Keep a copy of the final order safely, as it specifies exact rights, obligations, and deadlines.',
      icon: Icons.gavel_rounded,
    ),
    _ProcedureStep(
      number: 5,
      title: 'Appeal & Review',
      shortTitle: 'Appeal',
      summary:
          'If a party believes a legal or procedural error occurred, they may ask a higher court to review the decision.',
      whatHappens: [
        'An appeal is filed before a higher court within the allowed time limit.',
        'The appellate court examines the case record and legal arguments.',
        'It may uphold, modify, reverse, or send the case back for reconsideration.',
      ],
      tip:
          'Appeals follow strict statutory deadlines—seek legal guidance promptly if you plan to challenge an order.',
      icon: Icons.upgrade_rounded,
    ),
  ];

  void _goToStep(int index) {
    if (index < 0 || index >= _steps.length) return;
    setState(() => _currentStep = index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final step = _steps[_currentStep];
    final progress = (_currentStep + 1) / _steps.length;
    final accent = AppColors.resolveAccent(
      AppColors.primary,
      theme.brightness,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Court Procedure')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 820,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Step ${step.number} of ${_steps.length}',
                      style: theme.textTheme.labelLarge?.copyWith(color: accent),
                    ),
                    Text(
                      '${(progress * 100).round()}% complete',
                      style: theme.textTheme.labelMedium,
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
                const SizedBox(height: AppSpacing.lg),

                // Interactive step selector pills
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(_steps.length, (index) {
                      final item = _steps[index];
                      final isSelected = index == _currentStep;
                      return Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.xs),
                        child: ChoiceChip(
                          label: Text('${item.number}. ${item.shortTitle}'),
                          selected: isSelected,
                          onSelected: (_) => _goToStep(index),
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),

                // Active step detail card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.14),
                                borderRadius:
                                    BorderRadius.circular(AppRadius.md),
                              ),
                              child: Icon(step.icon, color: accent, size: 24),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'STAGE ${step.number}',
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: accent,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.9,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    step.title,
                                    style: theme.textTheme.headlineSmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(step.summary, style: theme.textTheme.bodyLarge),
                        const SizedBox(height: AppSpacing.lg),
                        Text(
                          'What happens in this stage',
                          style: theme.textTheme.titleSmall,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        ...step.whatHappens.map(
                          (point) => Padding(
                            padding:
                                const EdgeInsets.only(bottom: AppSpacing.xs),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.check_circle_outline_rounded,
                                  size: 18,
                                  color: accent,
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Text(
                                    point,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: colors.onSurface,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: colors.outlineVariant.withValues(alpha: 0.65),
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            border: Border.all(color: colors.outline),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.lightbulb_outline_rounded,
                                size: 18,
                                color: AppColors.resolveAccent(
                                  AppColors.accent,
                                  theme.brightness,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Text(
                                  step.tip,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),

                // Previous / Next navigation controls
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _currentStep > 0
                            ? () => _goToStep(_currentStep - 1)
                            : null,
                        icon: const Icon(Icons.arrow_back_rounded, size: 18),
                        label: const Text('Previous'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _currentStep < _steps.length - 1
                          ? FilledButton.icon(
                              onPressed: () => _goToStep(_currentStep + 1),
                              iconAlignment: IconAlignment.end,
                              icon: const Icon(
                                Icons.arrow_forward_rounded,
                                size: 18,
                              ),
                              label: const Text('Next step'),
                            )
                          : FilledButton.icon(
                              onPressed: () => Navigator.of(context).maybePop(),
                              icon: const Icon(
                                Icons.check_rounded,
                                size: 18,
                              ),
                              label: const Text('Finish guide'),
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
  }
}
