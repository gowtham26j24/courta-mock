import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../providers/profile_controller.dart';
import '../providers/progress_controller.dart';
import '../providers/saved_terms_controller.dart';
import '../providers/theme_controller.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../utils/navigation_helpers.dart';
import '../utils/responsive.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';
import '../widgets/stat_card.dart';

/// Profile tab with editable learner details, statistics, completed activities,
/// appearance settings, and app info.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.themeController,
    this.profileController,
    this.progressController,
    this.savedTermsController,
  });

  final ThemeController themeController;
  final ProfileController? profileController;
  final ProgressController? progressController;
  final SavedTermsController? savedTermsController;

  Future<void> _showEditProfileDialog(BuildContext context) async {
    final controller = profileController;
    if (controller == null) return;

    final nameController = TextEditingController(text: controller.name);
    final roleController = TextEditingController(text: controller.role);

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Learner name',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: roleController,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Role or learning goal',
                prefixIcon: Icon(Icons.school_outlined),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true) {
      await controller.updateProfile(
        name: nameController.text,
        role: roleController.text,
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('Profile updated successfully'),
              duration: Duration(seconds: 2),
            ),
          );
      }
    }

    nameController.dispose();
    roleController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final width = MediaQuery.sizeOf(context).width.round();
    final sizeClass = Responsive.of(context);
    final totalTopics = CourtaData.entries.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 820,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Editable learner details card
                if (profileController != null) ...[
                  ListenableBuilder(
                    listenable: profileController!,
                    builder: (context, _) => Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: colors.primary,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                profileController!.initials,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: colors.onPrimary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    profileController!.name,
                                    style: theme.textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    profileController!.role,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Edit profile',
                              onPressed: () => _showEditProfileDialog(context),
                              icon: const Icon(Icons.edit_outlined),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                ],

                // Live learning statistics
                if (progressController != null || savedTermsController != null) ...[
                  const SectionHeader(
                    title: 'Learning statistics',
                    subtitle: 'Your progress across Courta',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ListenableBuilder(
                    listenable: Listenable.merge([
                      if (progressController != null) progressController!,
                      if (savedTermsController != null) savedTermsController!,
                    ]),
                    builder: (context, _) {
                      final completed = progressController?.completedCount ?? 0;
                      final bestQuiz = progressController?.bestQuizPercent;
                      final savedCount =
                          savedTermsController?.savedIds.length ?? 0;

                      return LayoutBuilder(
                        builder: (context, constraints) {
                          final columns = Responsive.gridColumns(
                            constraints.maxWidth,
                            compact: 2,
                            medium: 3,
                            expanded: 3,
                          );
                          const gap = AppSpacing.md;
                          final itemWidth =
                              (constraints.maxWidth - (gap * (columns - 1))) /
                                  columns;

                          return Wrap(
                            spacing: gap,
                            runSpacing: gap,
                            children: [
                              SizedBox(
                                width: itemWidth,
                                child: StatCard(
                                  icon: Icons.check_circle_outline_rounded,
                                  label: 'Completed',
                                  value: '$completed',
                                  caption: 'of $totalTopics topics',
                                  accentColor: AppColors.resolveAccent(
                                    AppColors.success,
                                    theme.brightness,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: itemWidth,
                                child: StatCard(
                                  icon: Icons.emoji_events_outlined,
                                  label: 'Best Quiz',
                                  value: bestQuiz == null ? '—' : '$bestQuiz%',
                                  caption: 'Top score',
                                  accentColor: AppColors.resolveAccent(
                                    AppColors.accent,
                                    theme.brightness,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: itemWidth,
                                child: StatCard(
                                  icon: Icons.bookmark_outline_rounded,
                                  label: 'Saved',
                                  value: '$savedCount',
                                  caption: 'Bookmarked terms',
                                  accentColor: colors.primary,
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                ],

                // Completed activities list
                if (progressController != null)
                  ListenableBuilder(
                    listenable: progressController!,
                    builder: (context, _) {
                      final doneEntries = CourtaData.entries
                          .where((e) => progressController!.isCompleted(e.id))
                          .toList();
                      if (doneEntries.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionHeader(
                            title: 'Completed activities',
                            subtitle: 'Topics you have opened and reviewed',
                            actionLabel: 'All stats',
                            onAction: () => Navigator.of(context)
                                .pushNamed(AppRoutes.progress),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          ...doneEntries.take(4).map((entry) {
                            final category =
                                CourtaData.categoryById(entry.categoryId);
                            return Padding(
                              padding:
                                  const EdgeInsets.only(bottom: AppSpacing.xs),
                              child: Card(
                                clipBehavior: Clip.antiAlias,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.check_circle_rounded,
                                    color: AppColors.resolveAccent(
                                      AppColors.success,
                                      theme.brightness,
                                    ),
                                  ),
                                  title: Text(entry.title),
                                  subtitle: Text(category.title),
                                  trailing:
                                      const Icon(Icons.chevron_right_rounded),
                                  onTap: () => openTermDetail(context, entry),
                                ),
                              ),
                            );
                          }),
                          const SizedBox(height: AppSpacing.xxl),
                        ],
                      );
                    },
                  ),

                const SectionHeader(
                  title: 'Appearance',
                  subtitle: 'Dark mode, light mode, and readable text size',
                ),
                const SizedBox(height: AppSpacing.md),
                ListenableBuilder(
                  listenable: themeController,
                  builder: (context, _) => Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.palette_outlined,
                                color: colors.primary,
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Theme mode',
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    Text(
                                      'Current: ${themeController.modeLabel}',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          SizedBox(
                            width: double.infinity,
                            child: SegmentedButton<ThemeMode>(
                              showSelectedIcon: false,
                              segments: const [
                                ButtonSegment(
                                  value: ThemeMode.system,
                                  icon: Icon(Icons.brightness_auto_outlined),
                                  label: Text('System'),
                                ),
                                ButtonSegment(
                                  value: ThemeMode.light,
                                  icon: Icon(Icons.light_mode_outlined),
                                  label: Text('Light'),
                                ),
                                ButtonSegment(
                                  value: ThemeMode.dark,
                                  icon: Icon(Icons.dark_mode_outlined),
                                  label: Text('Dark'),
                                ),
                              ],
                              selected: {themeController.themeMode},
                              onSelectionChanged: (selection) {
                                themeController.setThemeMode(selection.first);
                              },
                            ),
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          const Divider(),
                          const SizedBox(height: AppSpacing.md),
                          Row(
                            children: [
                              Icon(
                                Icons.text_fields_rounded,
                                color: colors.secondary,
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Text size',
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    Text(
                                      'Current: ${themeController.textScaleLabel}',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          SizedBox(
                            width: double.infinity,
                            child: SegmentedButton<double>(
                              showSelectedIcon: false,
                              segments: const [
                                ButtonSegment(
                                  value: 0.9,
                                  label: Text('Small'),
                                ),
                                ButtonSegment(
                                  value: 1.0,
                                  label: Text('Normal'),
                                ),
                                ButtonSegment(
                                  value: 1.15,
                                  label: Text('Large'),
                                ),
                              ],
                              selected: {themeController.textScale},
                              onSelectionChanged: (selection) {
                                themeController.setTextScale(selection.first);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                const SectionHeader(
                  title: 'Notifications',
                  subtitle: 'Manage daily learning reminder preferences',
                ),
                const SizedBox(height: AppSpacing.md),
                ListenableBuilder(
                  listenable: themeController,
                  builder: (context, _) => Card(
                    child: SwitchListTile(
                      secondary: Icon(
                        Icons.notifications_outlined,
                        color: colors.primary,
                      ),
                      title: const Text('Daily learning reminders'),
                      subtitle: Text(
                        themeController.notificationsEnabled
                            ? 'Enabled — daily court term reminders on'
                            : 'Paused — reminders turned off',
                      ),
                      value: themeController.notificationsEnabled,
                      onChanged: (value) =>
                          themeController.setNotificationsEnabled(value),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                const SectionHeader(
                  title: 'Layout & info',
                  subtitle: 'Responsive breakpoint and build metadata',
                ),
                const SizedBox(height: AppSpacing.md),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading:
                            Icon(Icons.devices_outlined, color: colors.secondary),
                        title: const Text('Active breakpoint'),
                        subtitle: Text('Viewport width: ${width}dp'),
                        trailing: Chip(
                          label: Text(
                            switch (sizeClass) {
                              ScreenSizeClass.compact => 'Compact',
                              ScreenSizeClass.medium => 'Medium',
                              ScreenSizeClass.expanded => 'Expanded',
                            },
                          ),
                        ),
                      ),
                      const Divider(),
                      ListTile(
                        leading: Icon(
                          Icons.insights_outlined,
                          color: colors.primary,
                        ),
                        title: const Text('Learning progress'),
                        subtitle: const Text(
                          'View completed topics, quiz scores & stats',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.progress),
                      ),
                      const Divider(),
                      ListTile(
                        leading: Icon(
                          Icons.school_outlined,
                          color: colors.tertiary,
                        ),
                        title: const Text('Replay onboarding'),
                        subtitle: const Text(
                          'Review court terms, legal awareness & activities',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.onboarding),
                      ),
                      const Divider(),
                      ListTile(
                        leading: Icon(Icons.info_outline, color: colors.primary),
                        title: const Text(AppConstants.appName),
                        subtitle: const Text(AppConstants.appTagline),
                        trailing: Text(
                          'v${AppConstants.appVersion}',
                          style: theme.textTheme.labelMedium,
                        ),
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
}
