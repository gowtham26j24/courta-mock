import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../providers/saved_terms_controller.dart';
import '../theme/app_colors.dart';
import '../utils/navigation_helpers.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';

/// Saved tab displaying bookmarked court terms and guides.
class SavedScreen extends StatelessWidget {
  const SavedScreen({
    super.key,
    required this.savedTermsController,
    required this.onLearnTap,
  });

  final SavedTermsController savedTermsController;
  final VoidCallback onLearnTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: savedTermsController,
          builder: (context, _) {
            final savedEntries = CourtaData.entries
                .where((e) => savedTermsController.isSaved(e.id))
                .toList();

            if (savedEntries.isEmpty) {
              return SingleChildScrollView(
                child: ResponsiveCenter(
                  child: EmptyStateView(
                    icon: Icons.bookmark_border_rounded,
                    title: 'No saved items yet',
                    message:
                        'Bookmark court terms and legal awareness guides from any term page to review them anytime offline.',
                    actionLabel: 'Browse Learn',
                    onAction: onLearnTap,
                  ),
                ),
              );
            }

            return SingleChildScrollView(
              child: ResponsiveCenter(
                maxWidth: 860,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(
                      title: 'Bookmarked terms',
                      subtitle:
                          '${savedEntries.length} saved item${savedEntries.length == 1 ? '' : 's'}',
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ...savedEntries.map((entry) {
                      final category = CourtaData.categoryById(entry.categoryId);
                      final accent = AppColors.resolveAccent(
                        category.accentColor,
                        theme.brightness,
                      );
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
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
                            trailing: IconButton(
                              tooltip: 'Remove from saved',
                              icon: Icon(
                                Icons.bookmark_rounded,
                                color: accent,
                              ),
                              onPressed: () =>
                                  savedTermsController.toggle(entry.id),
                            ),
                            onTap: () => openTermDetail(context, entry),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
