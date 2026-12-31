import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';

class _RealLifeExample {
  const _RealLifeExample({
    required this.stage,
    required this.title,
    required this.scenario,
    required this.whatToDo,
    required this.lesson,
    required this.icon,
    required this.accentColor,
  });

  final String stage;
  final String title;
  final String scenario;
  final String whatToDo;
  final String lesson;
  final IconData icon;
  final Color accentColor;
}

/// Relatable real-life examples paired with basic court procedure stages.
class RealLifeExamplesScreen extends StatefulWidget {
  const RealLifeExamplesScreen({super.key});

  @override
  State<RealLifeExamplesScreen> createState() => _RealLifeExamplesScreenState();
}

class _RealLifeExamplesScreenState extends State<RealLifeExamplesScreen> {
  int _selectedIndex = 0;

  static const List<_RealLifeExample> _examples = [
    _RealLifeExample(
      stage: 'STEP 1 · FILING & NOTICE',
      title: 'Unreturned Rental Deposit',
      scenario:
          'A student moves out of a rented room in good condition, but the landlord refuses to return the security deposit despite repeated messages.',
      whatToDo:
          'The tenant saves the lease, handover photos, and messages, then sends a polite written demand before filing a civil claim with the right local court.',
      lesson:
          'Clear written records and official notice make it easier for the court to understand the dispute quickly.',
      icon: Icons.home_work_outlined,
      accentColor: AppColors.primary,
    ),
    _RealLifeExample(
      stage: 'STEP 2 · WRITTEN RESPONSE',
      title: 'Receiving a Summons Notice',
      scenario:
          'A small shop owner receives a formal court notice claiming a supplier invoice was never paid.',
      whatToDo:
          'Instead of ignoring the letter, the shop owner checks the due date, gathers bank transfer receipts, and submits a clear written reply on time.',
      lesson:
          'Responding within the deadline protects your right to be heard and prevents an ex-parte order against you.',
      icon: Icons.mark_email_read_outlined,
      accentColor: AppColors.secondary,
    ),
    _RealLifeExample(
      stage: 'STEP 3 · EVIDENCE & HEARINGS',
      title: 'Faulty Appliance Claim',
      scenario:
          'A family buys a washing machine that stops working within a week, and the seller refuses a replacement.',
      whatToDo:
          'During the hearing, the family presents the original invoice, warranty card, repair request emails, and calm factual statements.',
      lesson:
          'Decisions rely on verifiable evidence—receipts, dates, and honest statements carry far more weight than opinions.',
      icon: Icons.receipt_long_outlined,
      accentColor: AppColors.accent,
    ),
    _RealLifeExample(
      stage: 'STEP 4 · JUDGMENT & ORDER',
      title: 'Road Accident Compensation',
      scenario:
          'After a minor collision, both drivers submit police reports, medical bills, and witness accounts to the court.',
      whatToDo:
          'Once the judge pronounces the order, both parties carefully read the written judgment for exact payment amounts and compliance dates.',
      lesson:
          'Always keep a certified copy of the final order so both sides know their exact legal obligations.',
      icon: Icons.gavel_rounded,
      accentColor: AppColors.success,
    ),
    _RealLifeExample(
      stage: 'STEP 5 · APPEAL & REVIEW',
      title: 'Challenging a Legal Error',
      scenario:
          'After a trial ends, a party notices the court overlooked an important signed contract clause in its written order.',
      whatToDo:
          'The party consults legal counsel quickly and files an appeal before the higher court within the statutory deadline.',
      lesson:
          'Appeals review errors of law or procedure—acting within the time limit is essential.',
      icon: Icons.upgrade_rounded,
      accentColor: AppColors.primary,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final example = _examples[_selectedIndex];
    final accent = AppColors.resolveAccent(
      example.accentColor,
      theme.brightness,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Real-Life Examples'),
        actions: [
          IconButton(
            tooltip: 'Open Court Procedure guide',
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.courtProcedure),
            icon: const Icon(Icons.route_outlined),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 820,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'Learn through everyday situations',
                  subtitle:
                      'Switch between examples to see how each court procedure step works in real life.',
                ),
                const SizedBox(height: AppSpacing.md),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(_examples.length, (index) {
                      final isSelected = index == _selectedIndex;
                      return Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.xs),
                        child: ChoiceChip(
                          label: Text('Example ${index + 1}'),
                          selected: isSelected,
                          onSelected: (_) =>
                              setState(() => _selectedIndex = index),
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.14),
                                borderRadius:
                                    BorderRadius.circular(AppRadius.md),
                              ),
                              child: Icon(
                                example.icon,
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
                                    example.stage,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: accent,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.8,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    example.title,
                                    style: theme.textTheme.headlineSmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        Text('The Situation', style: theme.textTheme.titleSmall),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(example.scenario, style: theme.textTheme.bodyLarge),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Step-by-Step Response',
                          style: theme.textTheme.titleSmall,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(example.whatToDo, style: theme.textTheme.bodyMedium),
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
                                color: accent,
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Text(
                                  example.lesson,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: colors.onSurface,
                                  ),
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
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _selectedIndex > 0
                            ? () => setState(() => _selectedIndex--)
                            : null,
                        icon: const Icon(Icons.arrow_back_rounded, size: 18),
                        label: const Text('Previous'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _selectedIndex < _examples.length - 1
                          ? FilledButton.icon(
                              onPressed: () =>
                                  setState(() => _selectedIndex++),
                              iconAlignment: IconAlignment.end,
                              icon: const Icon(
                                Icons.arrow_forward_rounded,
                                size: 18,
                              ),
                              label: const Text('Next example'),
                            )
                          : FilledButton.icon(
                              onPressed: () => Navigator.of(context)
                                  .pushNamed(AppRoutes.courtProcedure),
                              icon: const Icon(Icons.route_outlined, size: 18),
                              label: const Text('View procedure'),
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
