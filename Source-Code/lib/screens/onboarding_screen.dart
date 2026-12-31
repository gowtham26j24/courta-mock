import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/constants/app_spacing.dart';
import '../models/onboarding_page_item.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/courta_logo.dart';

/// Three-page responsive onboarding introducing Courta's core learning pillars.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    this.onComplete,
    this.nextRoute = AppRoutes.home,
  });

  /// Optional callback invoked when the user taps Skip or Get Started
  /// (e.g. to persist onboarding completion in local storage).
  final Future<void> Function()? onComplete;

  /// Route opened via [Navigator.pushReplacementNamed] upon completion.
  final String nextRoute;

  static const List<OnboardingPageItem> pages = [
    OnboardingPageItem(
      stepLabel: '1 OF 3 · COURT TERMS',
      title: 'Master Court Terms',
      description:
          'Understand essential courtroom vocabulary—from plaintiff and affidavit to jurisdiction and verdict—explained in clear, everyday language.',
      icon: Icons.gavel_rounded,
      secondaryIcon: Icons.menu_book_rounded,
      accentColor: AppColors.primary,
      highlights: [
        'Plain-language glossary',
        'Key courtroom roles',
        'Context-rich examples',
      ],
    ),
    OnboardingPageItem(
      stepLabel: '2 OF 3 · LEGAL AWARENESS',
      title: 'Build Legal Awareness',
      description:
          'Explore fundamental rights, how court proceedings unfold step by step, and practical knowledge that empowers informed citizens.',
      icon: Icons.balance_rounded,
      secondaryIcon: Icons.shield_outlined,
      accentColor: AppColors.secondary,
      highlights: [
        'Know your rights',
        'Procedure walkthroughs',
        'Everyday legal clarity',
      ],
    ),
    OnboardingPageItem(
      stepLabel: '3 OF 3 · LEARNING ACTIVITIES',
      title: 'Learn by Doing',
      description:
          'Reinforce concepts through interactive quizzes, guided mock courtroom scenarios, and bite-sized activities built for steady progress.',
      icon: Icons.quiz_outlined,
      secondaryIcon: Icons.emoji_events_outlined,
      accentColor: AppColors.accent,
      highlights: [
        'Interactive quizzes',
        'Mock case scenarios',
        'Track your milestones',
      ],
    ),
  ];

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isFinishing = false;

  bool get _isLastPage => _currentPage == OnboardingScreen.pages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handlePageChanged(int index) {
    if (_currentPage == index) return;
    setState(() => _currentPage = index);
  }

  Future<void> _handleNext() async {
    if (_isLastPage) {
      await _finishOnboarding();
      return;
    }

    await _pageController.nextPage(
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _handlePrevious() async {
    if (_currentPage == 0) return;
    await _pageController.previousPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _jumpToPage(int index) async {
    if (index == _currentPage) return;
    await _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 340),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _finishOnboarding() async {
    if (_isFinishing) return;
    _isFinishing = true;

    try {
      await widget.onComplete?.call();
    } catch (_) {
      // Allow navigation even if persistence fails.
    }

    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(widget.nextRoute);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isCompact = Responsive.isCompact(context);
    final activeColor = _resolveAccent(
      OnboardingScreen.pages[_currentPage],
      theme.brightness,
    );

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              children: [
                // Top brand header with Skip button
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isCompact ? AppSpacing.md : AppSpacing.xl,
                    vertical: AppSpacing.md,
                  ),
                  child: Row(
                    children: [
                      const CourtaBrandLockup(
                        label: AppConstants.appName,
                        logoSize: 32,
                      ),
                      const Spacer(),
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 220),
                        opacity: _isLastPage ? 0 : 1,
                        child: IgnorePointer(
                          ignoring: _isLastPage,
                          child: TextButton(
                            onPressed: _finishOnboarding,
                            child: Text(
                              'Skip',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Swipeable 3-page content
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: OnboardingScreen.pages.length,
                    onPageChanged: _handlePageChanged,
                    itemBuilder: (context, index) {
                      final item = OnboardingScreen.pages[index];
                      return _OnboardingPageView(
                        item: item,
                        accentColor: _resolveAccent(item, theme.brightness),
                        isCompact: isCompact,
                      );
                    },
                  ),
                ),

                // Bottom dots & action buttons
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    isCompact ? AppSpacing.lg : AppSpacing.xl,
                    AppSpacing.md,
                    isCompact ? AppSpacing.lg : AppSpacing.xl,
                    isCompact ? AppSpacing.xl : AppSpacing.xxl,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Tappable animated page indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          OnboardingScreen.pages.length,
                          (index) {
                            final isSelected = index == _currentPage;
                            return Semantics(
                              button: true,
                              selected: isSelected,
                              label: 'Page ${index + 1}',
                              child: GestureDetector(
                                onTap: () => _jumpToPage(index),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 260),
                                  curve: Curves.easeOutCubic,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.xxs,
                                  ),
                                  height: 8,
                                  width: isSelected ? 28 : 8,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? activeColor
                                        : colors.outline,
                                    borderRadius: BorderRadius.circular(
                                      AppRadius.pill,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // Navigation buttons: Back / Next / Get Started
                      Row(
                        children: [
                          if (_currentPage > 0 && !_isLastPage) ...[
                            OutlinedButton(
                              onPressed: _handlePrevious,
                              child: const Icon(
                                Icons.arrow_back_rounded,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                          ],
                          Expanded(
                            child: _isLastPage
                                ? FilledButton.icon(
                                    onPressed: _finishOnboarding,
                                    style: FilledButton.styleFrom(
                                      backgroundColor: activeColor,
                                      foregroundColor:
                                          theme.brightness == Brightness.dark
                                              ? AppColors.darkBackground
                                              : Colors.white,
                                      minimumSize: const Size.fromHeight(52),
                                    ),
                                    icon: const Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 20,
                                    ),
                                    label: const Text('Get Started'),
                                  )
                                : FilledButton.icon(
                                    onPressed: _handleNext,
                                    style: FilledButton.styleFrom(
                                      backgroundColor: activeColor,
                                      foregroundColor:
                                          theme.brightness == Brightness.dark
                                              ? AppColors.darkBackground
                                              : Colors.white,
                                      minimumSize: const Size.fromHeight(52),
                                    ),
                                    iconAlignment: IconAlignment.end,
                                    icon: const Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 20,
                                    ),
                                    label: const Text('Next'),
                                  ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _resolveAccent(OnboardingPageItem item, Brightness brightness) {
    if (brightness == Brightness.light) return item.accentColor;
    if (item.accentColor == AppColors.primary) return AppColors.primaryDark;
    if (item.accentColor == AppColors.secondary) return AppColors.secondaryDark;
    return AppColors.accentDark;
  }
}

class _OnboardingPageView extends StatelessWidget {
  const _OnboardingPageView({
    required this.item,
    required this.accentColor,
    required this.isCompact,
  });

  final OnboardingPageItem item;
  final Color accentColor;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final illustration = _OnboardingIllustration(
      icon: item.icon,
      secondaryIcon: item.secondaryIcon,
      accentColor: accentColor,
      compact: isCompact,
    );

    final copy = _OnboardingCopy(
      item: item,
      accentColor: accentColor,
      centered: isCompact,
    );

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? AppSpacing.lg : AppSpacing.xl,
        vertical: AppSpacing.md,
      ),
      child: isCompact
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: AppSpacing.sm),
                illustration,
                const SizedBox(height: AppSpacing.xxl),
                copy,
              ],
            )
          : Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 5, child: illustration),
                  const SizedBox(width: AppSpacing.xxxl),
                  Expanded(flex: 6, child: copy),
                ],
              ),
            ),
    );
  }
}

class _OnboardingIllustration extends StatelessWidget {
  const _OnboardingIllustration({
    required this.icon,
    required this.secondaryIcon,
    required this.accentColor,
    required this.compact,
  });

  final IconData icon;
  final IconData secondaryIcon;
  final Color accentColor;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final boxSize = compact ? 228.0 : 280.0;
    final surfaceColor = Theme.of(context).colorScheme.surface;

    return Center(
      child: SizedBox(
        width: boxSize,
        height: boxSize,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Soft outer tinted circle
            Container(
              width: boxSize,
              height: boxSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    accentColor.withValues(alpha: isDark ? 0.24 : 0.16),
                    accentColor.withValues(alpha: isDark ? 0.05 : 0.03),
                  ],
                ),
                border: Border.all(
                  color: accentColor.withValues(alpha: 0.2),
                  width: 1.5,
                ),
              ),
            ),

            // Inner elevated icon card
            Container(
              width: boxSize * 0.56,
              height: boxSize * 0.56,
              decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: BorderRadius.circular(AppRadius.xl + 4),
                border: Border.all(
                  color: accentColor.withValues(alpha: 0.28),
                ),
                boxShadow: [
                  BoxShadow(
                    color: accentColor.withValues(alpha: isDark ? 0.22 : 0.14),
                    blurRadius: 28,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Icon(
                icon,
                size: boxSize * 0.28,
                color: accentColor,
              ),
            ),

            // Secondary floating badge (top-right)
            Positioned(
              top: boxSize * 0.11,
              right: boxSize * 0.09,
              child: Container(
                width: boxSize * 0.22,
                height: boxSize * 0.22,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  boxShadow: [
                    BoxShadow(
                      color: accentColor.withValues(alpha: 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Icon(
                  secondaryIcon,
                  size: boxSize * 0.11,
                  color: isDark ? AppColors.darkBackground : Colors.white,
                ),
              ),
            ),

            // Decorative subtle dot (bottom-left)
            Positioned(
              bottom: boxSize * 0.15,
              left: boxSize * 0.13,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.accentDark.withValues(alpha: 0.85)
                      : AppColors.accent.withValues(alpha: 0.85),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingCopy extends StatelessWidget {
  const _OnboardingCopy({
    required this.item,
    required this.accentColor,
    required this.centered,
  });

  final OnboardingPageItem item;
  final Color accentColor;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final align = centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = centered ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: align,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xxs + 2,
          ),
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Text(
            item.stepLabel,
            style: theme.textTheme.labelSmall?.copyWith(
              color: accentColor,
              letterSpacing: 0.9,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          item.title,
          style: (centered
                  ? theme.textTheme.headlineMedium
                  : theme.textTheme.displaySmall)
              ?.copyWith(fontWeight: FontWeight.w800),
          textAlign: textAlign,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          item.description,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colors.onSurfaceVariant,
          ),
          textAlign: textAlign,
        ),
        const SizedBox(height: AppSpacing.xl),
        Wrap(
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: item.highlights
              .map(
                (label) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(color: colors.outline),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: 16,
                        color: accentColor,
                      ),
                      const SizedBox(width: AppSpacing.xxs + 2),
                      Text(
                        label,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
