import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/constants/app_spacing.dart';
import '../models/nav_destination_item.dart';
import '../providers/profile_controller.dart';
import '../providers/progress_controller.dart';
import '../providers/saved_terms_controller.dart';
import '../providers/theme_controller.dart';
import '../utils/responsive.dart';
import '../widgets/courta_logo.dart';
import 'explore_screen.dart';
import 'home_screen.dart';
import 'practice_screen.dart';
import 'saved_screen.dart';
import 'settings_screen.dart';

/// Adaptive root shell with 5 tabs: Home, Learn, Practice, Saved, and Profile.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.themeController,
    required this.savedTermsController,
    required this.progressController,
    required this.profileController,
  });

  final ThemeController themeController;
  final SavedTermsController savedTermsController;
  final ProgressController progressController;
  final ProfileController profileController;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  static const List<NavDestinationItem> _destinations = [
    NavDestinationItem(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
      tooltip: 'Home dashboard',
    ),
    NavDestinationItem(
      label: 'Learn',
      icon: Icons.menu_book_outlined,
      selectedIcon: Icons.menu_book_rounded,
      tooltip: 'Browse court terms & guides',
    ),
    NavDestinationItem(
      label: 'Practice',
      icon: Icons.quiz_outlined,
      selectedIcon: Icons.quiz_rounded,
      tooltip: 'Quizzes & scenarios',
    ),
    NavDestinationItem(
      label: 'Saved',
      icon: Icons.bookmark_border_rounded,
      selectedIcon: Icons.bookmark_rounded,
      tooltip: 'Saved terms & guides',
    ),
    NavDestinationItem(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      selectedIcon: Icons.person_rounded,
      tooltip: 'Profile & settings',
    ),
  ];

  void _selectTab(int index) {
    if (_selectedIndex == index) return;
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final sizeClass = Responsive.of(context);
    final isCompact = sizeClass == ScreenSizeClass.compact;
    final isExpanded = sizeClass == ScreenSizeClass.expanded;
    final colors = Theme.of(context).colorScheme;

    final pages = <Widget>[
      HomeScreen(
        onExploreTap: () => _selectTab(1),
        onSettingsTap: () => _selectTab(4),
        themeController: widget.themeController,
      ),
      const ExploreScreen(),
      const PracticeScreen(),
      SavedScreen(
        savedTermsController: widget.savedTermsController,
        onLearnTap: () => _selectTab(1),
      ),
      SettingsScreen(
        themeController: widget.themeController,
        profileController: widget.profileController,
        progressController: widget.progressController,
        savedTermsController: widget.savedTermsController,
      ),
    ];

    final content = IndexedStack(index: _selectedIndex, children: pages);

    final shell = isCompact
        ? Scaffold(
            body: content,
            bottomNavigationBar: DecoratedBox(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: colors.outline)),
              ),
              child: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: _selectTab,
                destinations: _destinations
                    .map(
                      (item) => NavigationDestination(
                        icon: Icon(item.icon),
                        selectedIcon: Icon(item.selectedIcon),
                        label: item.label,
                        tooltip: item.tooltip,
                      ),
                    )
                    .toList(),
              ),
            ),
          )
        : Scaffold(
            body: Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(right: BorderSide(color: colors.outline)),
                  ),
                  child: NavigationRail(
                    extended: isExpanded,
                    minWidth: 80,
                    minExtendedWidth: 232,
                    labelType: isExpanded
                        ? NavigationRailLabelType.none
                        : NavigationRailLabelType.all,
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: _selectTab,
                    leading: _BrandRailHeader(extended: isExpanded),
                    destinations: _destinations
                        .map(
                          (item) => NavigationRailDestination(
                            icon: Icon(item.icon),
                            selectedIcon: Icon(item.selectedIcon),
                            label: Text(item.label),
                          ),
                        )
                        .toList(),
                  ),
                ),
                Expanded(child: content),
              ],
            ),
          );

    return PopScope(
      canPop: _selectedIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _selectedIndex != 0) {
          _selectTab(0);
        }
      },
      child: shell,
    );
  }
}

class _BrandRailHeader extends StatelessWidget {
  const _BrandRailHeader({required this.extended});

  final bool extended;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const badge = CourtaLogo(size: 40);

    if (!extended) {
      return const Padding(
        padding: EdgeInsets.only(top: AppSpacing.md, bottom: AppSpacing.xl),
        child: badge,
      );
    }

    return Container(
      width: 200,
      padding: const EdgeInsets.only(
        top: AppSpacing.lg,
        bottom: AppSpacing.xxl,
        left: AppSpacing.sm,
      ),
      child: Row(
        children: [
          badge,
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppConstants.appName,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'v${AppConstants.appVersion}',
                  style: theme.textTheme.labelSmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
