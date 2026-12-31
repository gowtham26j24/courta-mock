import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../models/learning_item.dart';
import '../providers/theme_controller.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../utils/navigation_helpers.dart';
import '../utils/responsive.dart';
import '../widgets/courta_logo.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';

/// Main Courta dashboard with welcome banner, live search, categories,
/// learning shortcuts, and term of the day.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onExploreTap,
    required this.onSettingsTap,
    required this.themeController,
  });

  final VoidCallback onExploreTap;
  final VoidCallback onSettingsTap;
  final ThemeController themeController;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _dailyOffset = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final sizeClass = Responsive.of(context);
    final query = _searchQuery.trim().toLowerCase();

    return Scaffold(
      appBar: AppBar(
        title: sizeClass == ScreenSizeClass.compact
            ? const CourtaBrandLockup(label: AppConstants.appName)
            : const Text('Home'),
        actions: [
          IconButton(
            tooltip: 'Toggle appearance',
            onPressed: () {
              final next =
                  isDark ? ThemeMode.light : ThemeMode.dark;
              widget.themeController.setThemeMode(next);
            },
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: widget.onSettingsTap,
            icon: const Icon(Icons.tune_outlined),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome banner
                _WelcomeBanner(
                  isDark: isDark,
                  onStartQuiz: () =>
                      Navigator.of(context).pushNamed(AppRoutes.quiz),
                  onBrowseGlossary: () => openCategory(
                    context,
                    CourtaData.categoryById(CourtaData.legalTermsId),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Live search bar
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _searchQuery = value),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search court terms, topics, or shortcuts...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            onPressed: _clearSearch,
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),

                if (query.isNotEmpty)
                  _SearchResultsSection(
                    query: query,
                    rawQuery: _searchQuery.trim(),
                    onClear: _clearSearch,
                  )
                else ...[
                  // Categories section
                  SectionHeader(
                    title: 'Categories',
                    subtitle: 'Build foundational knowledge step by step',
                    actionLabel: 'See all',
                    onAction: widget.onExploreTap,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = Responsive.gridColumns(
                        constraints.maxWidth,
                        compact: 2,
                        medium: 2,
                        expanded: 4,
                      );
                      const gap = AppSpacing.md;
                      final itemWidth =
                          (constraints.maxWidth - (gap * (columns - 1))) /
                              columns;

                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: CourtaData.categories
                            .map(
                              (category) => SizedBox(
                                width: itemWidth,
                                child: _CategoryCard(
                                  category: category,
                                  entryCount: CourtaData.entriesForCategory(
                                    category.id,
                                  ).length,
                                  onTap: () => openCategory(context, category),
                                ),
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  // Learning shortcuts section
                  SectionHeader(
                    title: 'Learning shortcuts',
                    subtitle: 'Jump straight into guided study or practice',
                    actionLabel: 'Practice',
                    onAction: () =>
                        Navigator.of(context).pushNamed(AppRoutes.quiz),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = Responsive.gridColumns(
                        constraints.maxWidth,
                        compact: 1,
                        medium: 2,
                        expanded: 2,
                      );
                      const gap = AppSpacing.md;
                      final itemWidth =
                          (constraints.maxWidth - (gap * (columns - 1))) /
                              columns;

                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: CourtaData.shortcuts
                            .map(
                              (shortcut) => SizedBox(
                                width: itemWidth,
                                child: _ShortcutCard(
                                  shortcut: shortcut,
                                  onTap: () => openShortcut(context, shortcut),
                                ),
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  // Daily learning spotlight (rotates by date & refreshes manually)
                  _TermSpotlightCard(
                    entry: CourtaData.dailyTermForDate(
                      DateTime.now(),
                      offset: _dailyOffset,
                    ),
                    onRefresh: () => setState(() => _dailyOffset++),
                    onReadMore: () => openTermDetail(
                      context,
                      CourtaData.dailyTermForDate(
                        DateTime.now(),
                        offset: _dailyOffset,
                      ),
                    ),
                    onOpenGlossary: () => Navigator.of(context)
                        .pushNamed(AppRoutes.courtTerms),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({
    required this.isDark,
    required this.onStartQuiz,
    required this.onBrowseGlossary,
  });

  final bool isDark;
  final VoidCallback onStartQuiz;
  final VoidCallback onBrowseGlossary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCompact = Responsive.isCompact(context);

    final gradientColors = isDark
        ? const [Color(0xFF1A2D46), Color(0xFF163A42)]
        : const [AppColors.primary, AppColors.secondary];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isCompact ? AppSpacing.lg : AppSpacing.xl),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xxs + 1,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Text(
              'WELCOME TO ${AppConstants.appName.toUpperCase()}',
              style: theme.textTheme.labelSmall?.copyWith(
                color: Colors.white,
                letterSpacing: 1.0,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Learn the language of the courtroom',
            style: (isCompact
                    ? theme.textTheme.headlineSmall
                    : theme.textTheme.headlineMedium)
                ?.copyWith(color: Colors.white, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: AppSpacing.xs),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 580),
            child: Text(
              'Search court terms, explore legal awareness guides, and practice with quick interactive quizzes.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.88),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              FilledButton.icon(
                onPressed: onBrowseGlossary,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primary,
                ),
                icon: const Icon(Icons.menu_book_rounded, size: 18),
                label: const Text('Explore glossary'),
              ),
              OutlinedButton.icon(
                onPressed: onStartQuiz,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.5)),
                ),
                icon: const Icon(Icons.quiz_outlined, size: 18),
                label: const Text('Take daily quiz'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.entryCount,
    required this.onTap,
  });

  final LearningCategory category;
  final int entryCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final accent = AppColors.resolveAccent(
      category.accentColor,
      theme.brightness,
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Icon(category.icon, color: accent, size: 22),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_outward_rounded,
                    size: 18,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                category.title,
                style: theme.textTheme.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                category.subtitle,
                style: theme.textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                '$entryCount topics',
                style: theme.textTheme.labelSmall?.copyWith(color: accent),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  const _ShortcutCard({
    required this.shortcut,
    required this.onTap,
  });

  final LearningShortcut shortcut;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final accent = AppColors.resolveAccent(
      shortcut.accentColor,
      theme.brightness,
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(shortcut.icon, color: accent, size: 24),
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
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colors.outlineVariant,
                            borderRadius: BorderRadius.circular(AppRadius.pill),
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
                      style: theme.textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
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
    );
  }
}

class _TermSpotlightCard extends StatelessWidget {
  const _TermSpotlightCard({
    required this.entry,
    required this.onRefresh,
    required this.onReadMore,
    required this.onOpenGlossary,
  });

  final LearningEntry entry;
  final VoidCallback onRefresh;
  final VoidCallback onReadMore;
  final VoidCallback onOpenGlossary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final accent = AppColors.resolveAccent(
      AppColors.accent,
      theme.brightness,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome_outlined, size: 18, color: accent),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  'DAILY LEARNING',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: accent,
                    letterSpacing: 0.9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(entry.tag, style: theme.textTheme.labelSmall),
                IconButton(
                  tooltip: 'Show another term',
                  visualDensity: VisualDensity.compact,
                  onPressed: onRefresh,
                  icon: Icon(
                    Icons.refresh_rounded,
                    size: 18,
                    color: accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(entry.title, style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xxs + 2),
            Text(
              entry.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                FilledButton.tonal(
                  onPressed: onReadMore,
                  child: const Text('Read example'),
                ),
                TextButton(
                  onPressed: onOpenGlossary,
                  child: const Text('Full glossary'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchResultsSection extends StatelessWidget {
  const _SearchResultsSection({
    required this.query,
    required this.rawQuery,
    required this.onClear,
  });

  final String query;
  final String rawQuery;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final matchingCategories = CourtaData.categories.where((c) {
      return c.title.toLowerCase().contains(query) ||
          c.subtitle.toLowerCase().contains(query);
    }).toList();

    final matchingEntries = CourtaData.searchEntries(query);

    final matchingShortcuts = CourtaData.shortcuts.where((s) {
      return s.title.toLowerCase().contains(query) ||
          s.subtitle.toLowerCase().contains(query);
    }).toList();

    final totalCount = matchingCategories.length +
        matchingEntries.length +
        matchingShortcuts.length;

    if (totalCount == 0) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.search_off_rounded,
                  size: 40,
                  color: colors.onSurfaceVariant,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'No results for "$rawQuery"',
                  style: theme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Try searching "Affidavit", "Quiz", "Rights", or "Subpoena".',
                  style: theme.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.md),
                TextButton(
                  onPressed: onClear,
                  child: const Text('Clear search'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Search results',
          subtitle: '$totalCount match${totalCount == 1 ? '' : 'es'} for "$rawQuery"',
          actionLabel: 'Clear',
          onAction: onClear,
        ),
        const SizedBox(height: AppSpacing.md),
        if (matchingEntries.isNotEmpty) ...[
          Text('Terms & guides', style: theme.textTheme.labelLarge),
          const SizedBox(height: AppSpacing.xs),
          ...matchingEntries.map((entry) {
            final category = CourtaData.categoryById(entry.categoryId);
            final accent = AppColors.resolveAccent(
              category.accentColor,
              theme.brightness,
            );
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  leading: Icon(category.icon, color: accent),
                  title: Text(entry.title),
                  subtitle: Text(
                    entry.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => openTermDetail(context, entry),
                ),
              ),
            );
          }),
          const SizedBox(height: AppSpacing.md),
        ],
        if (matchingCategories.isNotEmpty) ...[
          Text('Categories', style: theme.textTheme.labelLarge),
          const SizedBox(height: AppSpacing.xs),
          ...matchingCategories.map((category) {
            final accent = AppColors.resolveAccent(
              category.accentColor,
              theme.brightness,
            );
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  leading: Icon(category.icon, color: accent),
                  title: Text(category.title),
                  subtitle: Text(category.subtitle),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => openCategory(context, category),
                ),
              ),
            );
          }),
          const SizedBox(height: AppSpacing.md),
        ],
        if (matchingShortcuts.isNotEmpty) ...[
          Text('Shortcuts', style: theme.textTheme.labelLarge),
          const SizedBox(height: AppSpacing.xs),
          ...matchingShortcuts.map((shortcut) {
            final accent = AppColors.resolveAccent(
              shortcut.accentColor,
              theme.brightness,
            );
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  leading: Icon(shortcut.icon, color: accent),
                  title: Text(shortcut.title),
                  subtitle: Text(shortcut.subtitle),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => openShortcut(context, shortcut),
                ),
              ),
            );
          }),
        ],
      ],
    );
  }
}
