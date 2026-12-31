import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../theme/app_colors.dart';

/// Custom geometric brand emblem for Courta.
///
/// Renders sharply at any size without external image assets.
class CourtaLogo extends StatelessWidget {
  const CourtaLogo({
    super.key,
    this.size = 40,
    this.inverted = false,
    this.showShadow = false,
  });

  /// Overall width and height of the rounded emblem.
  final double size;

  /// Uses a translucent white badge suitable for dark/gradient backgrounds.
  final bool inverted;

  /// Adds a subtle soft elevation halo (ideal for the splash screen).
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    final radius = size * 0.28;
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: inverted
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.24),
                  Colors.white.withValues(alpha: 0.08),
                ],
              )
            : LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colors.primary,
                  colors.secondary,
                ],
              ),
        border: inverted
            ? Border.all(
                color: Colors.white.withValues(alpha: 0.42),
                width: (size * 0.02).clamp(1.0, 2.2),
              )
            : null,
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.22),
                  blurRadius: size * 0.32,
                  offset: Offset(0, size * 0.1),
                ),
                BoxShadow(
                  color: (inverted ? Colors.white : colors.primary)
                      .withValues(alpha: 0.18),
                  blurRadius: size * 0.45,
                ),
              ]
            : null,
      ),
      child: CustomPaint(
        painter: _CourtaMarkPainter(
          strokeColor: inverted ? Colors.white : colors.onPrimary,
          accentColor: inverted ? AppColors.accentDark : AppColors.accent,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _CourtaMarkPainter extends CustomPainter {
  const _CourtaMarkPainter({
    required this.strokeColor,
    required this.accentColor,
  });

  final Color strokeColor;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final strokeWidth = size.width * 0.115;

    final arcPaint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Outer open architectural "C" arc.
    final outerRect = Rect.fromCircle(
      center: center,
      radius: size.width * 0.275,
    );
    canvas.drawArc(
      outerRect,
      0.68, // start angle (~39 deg)
      4.92, // sweep angle (~282 deg) leaving a clean right opening
      false,
      arcPaint,
    );

    // Subtle inner horizon bar balancing the emblem.
    final innerBarPaint = Paint()
      ..color = strokeColor.withValues(alpha: 0.72)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth * 0.58
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawLine(
      Offset(center.dx - size.width * 0.08, center.dy),
      Offset(center.dx + size.width * 0.16, center.dy),
      innerBarPaint,
    );

    // Warm brass accent node positioned in the right opening.
    final accentPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(
      Offset(center.dx + size.width * 0.255, center.dy),
      size.width * 0.068,
      accentPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CourtaMarkPainter oldDelegate) {
    return oldDelegate.strokeColor != strokeColor ||
        oldDelegate.accentColor != accentColor;
  }
}

/// Compact inline brand mark combining [CourtaLogo] and app name text.
class CourtaBrandLockup extends StatelessWidget {
  const CourtaBrandLockup({
    super.key,
    required this.label,
    this.logoSize = 32,
  });

  final String label;
  final double logoSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CourtaLogo(size: logoSize),
        const SizedBox(width: AppSpacing.sm),
        Text(
          label,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
