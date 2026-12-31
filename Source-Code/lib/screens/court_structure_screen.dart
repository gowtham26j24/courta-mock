import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../theme/app_colors.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';

class _CourtLevel {
  const _CourtLevel({
    required this.levelLabel,
    required this.title,
    required this.subtitle,
    required this.jurisdiction,
    required this.presiding,
    required this.role,
    required this.example,
    required this.icon,
    required this.accentColor,
    required this.widthFactor,
  });

  final String levelLabel;
  final String title;
  final String subtitle;
  final String jurisdiction;
  final String presiding;
  final String role;
  final String example;
  final IconData icon;
  final Color accentColor;
  final double widthFactor;
}

/// Visual hierarchy page explaining the Indian court structure and levels.
class CourtStructureScreen extends StatelessWidget {
  const CourtStructureScreen({super.key});

  static const List<_CourtLevel> _levels = [
    _CourtLevel(
      levelLabel: 'APEX LEVEL',
      title: 'Supreme Court of India',
      subtitle: 'Highest constitutional court in the country',
      jurisdiction: 'All of India (New Delhi)',
      presiding: 'Chief Justice of India & Supreme Court Judges',
      role:
          'Interprets the Constitution, resolves disputes between the Union and States, and hears final appeals from High Courts.',
      example:
          'When a constitutional right is challenged nationwide, the Supreme Court’s ruling becomes binding law across India.',
      icon: Icons.account_balance_rounded,
      accentColor: AppColors.primary,
      widthFactor: 0.78,
    ),
    _CourtLevel(
      levelLabel: 'STATE LEVEL',
      title: 'High Courts',
      subtitle: 'Top judicial body for states & union territories',
      jurisdiction: 'Respective State(s) / Union Territory',
      presiding: 'Chief Justice & High Court Judges',
      role:
          'Hears appeals from district courts, issues writs to protect fundamental rights, and supervises lower courts in its state.',
      example:
          'A citizen whose fundamental right is infringed by a state order may file a writ petition before the High Court.',
      icon: Icons.gavel_rounded,
      accentColor: AppColors.secondary,
      widthFactor: 0.86,
    ),
    _CourtLevel(
      levelLabel: 'DISTRICT LEVEL',
      title: 'District & Sessions Courts',
      subtitle: 'Primary trial & appellate courts at district level',
      jurisdiction: 'Each Administrative District',
      presiding: 'District Judge (civil) / Sessions Judge (criminal)',
      role:
          'Handles major civil disputes as District Courts and serious criminal offenses as Sessions Courts, plus appeals from lower courts.',
      example:
          'A high-value property suit is heard in the District Court; serious criminal trials go before the Sessions Court.',
      icon: Icons.balance_rounded,
      accentColor: AppColors.accent,
      widthFactor: 0.94,
    ),
    _CourtLevel(
      levelLabel: 'LOCAL LEVEL',
      title: 'Subordinate & Special Courts',
      subtitle: 'Civil Judges, Magistrates, Family Courts & Lok Adalats',
      jurisdiction: 'Local Taluka / Subdivision / City',
      presiding: 'Civil Judges, Judicial Magistrates, Lok Adalat Panels',
      role:
          'Serves as the first point of access for everyday civil disputes, minor criminal matters, family issues, and amicable settlements.',
      example:
          'Small contract disputes or traffic challans are commonly resolved at the Magistrate Court or through a Lok Adalat.',
      icon: Icons.groups_outlined,
      accentColor: AppColors.success,
      widthFactor: 1.0,
    ),
  ];

  void _showLevelDetails(BuildContext context, _CourtLevel level) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final accent = AppColors.resolveAccent(
      level.accentColor,
      theme.brightness,
    );

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.xs,
            AppSpacing.xl,
            AppSpacing.xxl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xxs + 1,
                ),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  level.levelLabel,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(level.title, style: theme.textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.md),
              _SheetInfoRow(
                label: 'Jurisdiction',
                value: level.jurisdiction,
              ),
              const SizedBox(height: AppSpacing.xs),
              _SheetInfoRow(
                label: 'Presiding Authority',
                value: level.presiding,
              ),
              const SizedBox(height: AppSpacing.md),
              Text('Key Role', style: theme.textTheme.titleSmall),
              const SizedBox(height: AppSpacing.xxs),
              Text(level.role, style: theme.textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.md),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: colors.outlineVariant.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: colors.outline),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Example',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(level.example, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Indian Court Structure')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 780,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'Integrated judicial hierarchy',
                  subtitle:
                      'India has a single, unified court system. Tap any level below to learn how it works.',
                ),
                const SizedBox(height: AppSpacing.xl),
                ...List.generate(_levels.length, (index) {
                  final level = _levels[index];
                  final accent = AppColors.resolveAccent(
                    level.accentColor,
                    theme.brightness,
                  );

                  return Column(
                    children: [
                      FractionallySizedBox(
                        widthFactor: level.widthFactor,
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                            side: BorderSide(
                              color: accent.withValues(alpha: 0.45),
                              width: 1.4,
                            ),
                          ),
                          child: InkWell(
                            onTap: () => _showLevelDetails(context, level),
                            child: Padding(
                              padding: const EdgeInsets.all(AppSpacing.lg),
                              child: Row(
                                children: [
                                  Container(
                                    width: 46,
                                    height: 46,
                                    decoration: BoxDecoration(
                                      color: accent.withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.md,
                                      ),
                                    ),
                                    child: Icon(
                                      level.icon,
                                      color: accent,
                                      size: 24,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.md),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          level.levelLabel,
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                            color: accent,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.8,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          level.title,
                                          style: theme.textTheme.titleMedium,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          level.subtitle,
                                          style: theme.textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    color: colors.onSurfaceVariant,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (index < _levels.length - 1)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Column(
                            children: [
                              Container(
                                width: 2,
                                height: 14,
                                color: colors.outline,
                              ),
                              Icon(
                                Icons.arrow_downward_rounded,
                                size: 18,
                                color: colors.onSurfaceVariant,
                              ),
                            ],
                          ),
                        ),
                    ],
                  );
                }),
                const SizedBox(height: AppSpacing.xl),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: colors.primary,
                          size: 20,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            'Appeals generally move upward from local courts to District Courts, High Courts, and finally the Supreme Court of India.',
                            style: theme.textTheme.bodyMedium,
                          ),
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

class _SheetInfoRow extends StatelessWidget {
  const _SheetInfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return RichText(
      text: TextSpan(
        style: theme.textTheme.bodyMedium,
        children: [
          TextSpan(
            text: '$label: ',
            style: theme.textTheme.titleSmall,
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}
