import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';
import '../widgets/responsive_center.dart';

/// Placeholder activity feed screen ready for future feature records.
class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key, required this.onExploreTap});

  final VoidCallback onExploreTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Activity')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            child: EmptyStateView(
              icon: Icons.history_rounded,
              title: 'No recent activity yet',
              message:
                  'Events and history entries will appear here once core features are added to Courta.',
              actionLabel: 'Explore modules',
              onAction: onExploreTap,
            ),
          ),
        ),
      ),
    );
  }
}
