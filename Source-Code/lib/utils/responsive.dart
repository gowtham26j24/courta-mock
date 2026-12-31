import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/constants/app_spacing.dart';

/// Screen size classifications following Material 3 responsive guidelines.
enum ScreenSizeClass { compact, medium, expanded }

/// Helpers for adapting spacing, grids, and navigation to viewport width.
abstract final class Responsive {
  static ScreenSizeClass sizeClassForWidth(double width) {
    if (width >= AppConstants.expandedBreakpoint) {
      return ScreenSizeClass.expanded;
    }
    if (width >= AppConstants.compactBreakpoint) {
      return ScreenSizeClass.medium;
    }
    return ScreenSizeClass.compact;
  }

  static ScreenSizeClass of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return sizeClassForWidth(width);
  }

  static bool isCompact(BuildContext context) =>
      of(context) == ScreenSizeClass.compact;

  static bool isMedium(BuildContext context) =>
      of(context) == ScreenSizeClass.medium;

  static bool isExpanded(BuildContext context) =>
      of(context) == ScreenSizeClass.expanded;

  static EdgeInsets pagePadding(BuildContext context) {
    return switch (of(context)) {
      ScreenSizeClass.compact => const EdgeInsets.all(AppSpacing.md),
      ScreenSizeClass.medium => const EdgeInsets.all(AppSpacing.xl),
      ScreenSizeClass.expanded => const EdgeInsets.all(AppSpacing.xxl),
    };
  }

  static int gridColumns(
    double width, {
    int compact = 1,
    int medium = 2,
    int expanded = 4,
  }) {
    return switch (sizeClassForWidth(width)) {
      ScreenSizeClass.compact => compact,
      ScreenSizeClass.medium => medium,
      ScreenSizeClass.expanded => expanded,
    };
  }
}

/// Switches between [compact], [medium], and [expanded] widget trees cleanly.
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.compact,
    this.medium,
    this.expanded,
  });

  final Widget compact;
  final Widget? medium;
  final Widget? expanded;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return switch (Responsive.sizeClassForWidth(constraints.maxWidth)) {
          ScreenSizeClass.expanded => expanded ?? medium ?? compact,
          ScreenSizeClass.medium => medium ?? compact,
          ScreenSizeClass.compact => compact,
        };
      },
    );
  }
}
