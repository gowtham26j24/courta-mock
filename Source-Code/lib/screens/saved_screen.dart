import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';
import '../widgets/responsive_center.dart';

/// Saved tab displaying bookmarked court terms and guides.
class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key, required this.onLearnTap});

  final VoidCallback onLearnTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            child: EmptyStateView(
              icon: Icons.bookmark_border_rounded,
              title: 'No saved items yet',
              message:
                  'Bookmark court terms and legal awareness guides from the Learn tab to review them anytime offline.',
              actionLabel: 'Browse Learn',
              onAction: onLearnTap,
            ),
          ),
        ),
      ),
    );
  }
}
