import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../models/learning_item.dart';
import '../providers/saved_terms_controller.dart';
import '../theme/app_colors.dart';
import '../utils/navigation_helpers.dart';
import '../widgets/responsive_center.dart';

/// Dedicated Court Terminology page with search, tag chips, and detailed sheets.
class CourtTermsScreen extends StatefulWidget {
  const CourtTermsScreen({super.key, this.savedTermsController});

  final SavedTermsController? savedTermsController;

  @override
  State<CourtTermsScreen> createState() => _CourtTermsScreenState();
}

class _CourtTermsScreenState extends State<CourtTermsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String _selectedTag = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final accent = AppColors.resolveAccent(
      AppColors.secondary,
      theme.brightness,
    );

    final allTerms = List<LearningEntry>.from(
      CourtaData.entriesForCategory(CourtaData.legalTermsId),
    )..sort((a, b) => a.title.compareTo(b.title));

    final tags = <String>[
      'All',
      ...{for (final term in allTerms) term.tag},
    ];

    final normalized = _query.trim().toLowerCase();
    final filtered = allTerms.where((term) {
      final matchesTag = _selectedTag == 'All' || term.tag == _selectedTag;
      final matchesQuery = normalized.isEmpty ||
          term.title.toLowerCase().contains(normalized) ||
          term.description.toLowerCase().contains(normalized) ||
          term.example.toLowerCase().contains(normalized) ||
          term.tag.toLowerCase().contains(normalized);
      return matchesTag && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Court Terms')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 880,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Important legal words explained in simple language. Tap any term to open its full explanation and real-world example.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search court terminology...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: tags.map((tag) {
                    final isSelected = tag == _selectedTag;
                    return ChoiceChip(
                      label: Text(tag),
                      selected: isSelected,
                      onSelected: (_) => setState(() => _selectedTag = tag),
                    );
                  }).toList(),
                ),
                const SizedBox(height: AppSpacing.lg),
                if (filtered.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.xxl),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 36,
                              color: colors.onSurfaceVariant,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              'No terms match your filter',
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            TextButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _query = '';
                                  _selectedTag = 'All';
                                });
                              },
                              child: const Text('Reset filters'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                else
                  ...filtered.map(
                    (term) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          leading: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(AppRadius.md),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              term.title.substring(0, 1).toUpperCase(),
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: accent,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          title: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  term.title,
                                  style: theme.textTheme.titleMedium,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.xs,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: accent.withValues(alpha: 0.1),
                                  borderRadius:
                                      BorderRadius.circular(AppRadius.pill),
                                ),
                                child: Text(
                                  term.tag,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: accent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              term.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                          trailing: widget.savedTermsController == null
                              ? Icon(
                                  Icons.chevron_right_rounded,
                                  color: colors.onSurfaceVariant,
                                )
                              : ListenableBuilder(
                                  listenable: widget.savedTermsController!,
                                  builder: (context, _) {
                                    final isSaved = widget
                                        .savedTermsController!
                                        .isSaved(term.id);
                                    return IconButton(
                                      tooltip: isSaved
                                          ? 'Remove bookmark'
                                          : 'Bookmark term',
                                      icon: Icon(
                                        isSaved
                                            ? Icons.bookmark_rounded
                                            : Icons.bookmark_border_rounded,
                                        color: isSaved
                                            ? accent
                                            : colors.onSurfaceVariant,
                                      ),
                                      onPressed: () => widget
                                          .savedTermsController!
                                          .toggle(term.id),
                                    );
                                  },
                                ),
                          onTap: () => openTermDetail(context, term),
                        ),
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
