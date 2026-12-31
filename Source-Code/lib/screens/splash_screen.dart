import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/constants/app_spacing.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/courta_logo.dart';

/// Animated launch screen displaying the Courta emblem, title, and loader.
///
/// Automatically replaces itself with [AppRoutes.home] once loading finishes.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.duration = const Duration(milliseconds: 2400),
    this.nextRoute = AppRoutes.home,
  });

  /// Total duration of the entrance and loading animation before navigation.
  final Duration duration;

  /// Route name navigated to using [Navigator.pushReplacementNamed].
  final String nextRoute;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _textFade;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _loaderFade;
  late final Animation<double> _progress;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.32, curve: Curves.easeOut),
    );
    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.42, curve: Curves.easeOutBack),
      ),
    );

    _textFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.22, 0.56, curve: Curves.easeOut),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.28),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.22, 0.56, curve: Curves.easeOutCubic),
      ),
    );

    _loaderFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.36, 0.62, curve: Curves.easeOut),
    );
    _progress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.18, 0.96, curve: Curves.easeInOutCubic),
    );

    _controller.addStatusListener(_onAnimationStatus);
    _controller.forward();
  }

  void _onAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      _navigateNext();
    }
  }

  void _navigateNext() {
    if (!mounted || _hasNavigated) return;
    _hasNavigated = true;
    Navigator.of(context).pushReplacementNamed(widget.nextRoute);
  }

  String _statusTextForProgress(double value) {
    if (value < 0.38) return 'Initializing ${AppConstants.appName}...';
    if (value < 0.78) return 'Preparing workspace...';
    return 'Ready';
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_onAnimationStatus);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isCompact = Responsive.isCompact(context);
    final logoSize = isCompact ? 92.0 : 108.0;

    final backgroundColors = isDark
        ? const [
            Color(0xFF0A1118),
            Color(0xFF12263A),
            Color(0xFF112E34),
          ]
        : const [
            Color(0xFF142843),
            AppColors.primary,
            AppColors.secondary,
          ];

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: backgroundColors,
          ),
        ),
        child: Stack(
          children: [
            // Ambient background rings
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => CustomPaint(
                  painter: _SplashBackdropPainter(
                    progress: _controller.value,
                    accentColor: AppColors.accentDark,
                  ),
                ),
              ),
            ),

            // Centered brand identity & loading indicator
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isCompact ? AppSpacing.xl : AppSpacing.xxl,
                  vertical: AppSpacing.xl,
                ),
                child: Column(
                  children: [
                    const Spacer(flex: 3),

                    // Animated Courta emblem with subtle expanding halo
                    FadeTransition(
                      opacity: _logoFade,
                      child: ScaleTransition(
                        scale: _logoScale,
                        child: AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            final pulse =
                                math.sin(_controller.value * math.pi * 2);
                            final haloScale = 1.0 + (pulse.abs() * 0.14);
                            return Stack(
                              alignment: Alignment.center,
                              children: [
                                Transform.scale(
                                  scale: haloScale,
                                  child: Container(
                                    width: logoSize + 28,
                                    height: logoSize + 28,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                        (logoSize + 28) * 0.3,
                                      ),
                                      border: Border.all(
                                        color: Colors.white.withValues(
                                          alpha: 0.16,
                                        ),
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                                child!,
                              ],
                            );
                          },
                          child: CourtaLogo(
                            size: logoSize,
                            inverted: true,
                            showShadow: true,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    // App name & tagline entrance
                    FadeTransition(
                      opacity: _textFade,
                      child: SlideTransition(
                        position: _textSlide,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              AppConstants.appName,
                              style: (isCompact
                                      ? theme.textTheme.displaySmall
                                      : theme.textTheme.displaySmall?.copyWith(
                                          fontSize: 42,
                                        ))
                                  ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              AppConstants.appTagline,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: Colors.white.withValues(alpha: 0.78),
                                letterSpacing: 0.2,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Spacer(flex: 2),

                    // Animated progress bar, pulsing dots & status label
                    FadeTransition(
                      opacity: _loaderFade,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 260),
                        child: AnimatedBuilder(
                          animation: _controller,
                          builder: (context, _) {
                            final progressValue = _progress.value;
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _PulsingDots(progress: _controller.value),
                                const SizedBox(height: AppSpacing.md),
                                ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(AppRadius.pill),
                                  child: LinearProgressIndicator(
                                    value: progressValue,
                                    minHeight: 5,
                                    backgroundColor:
                                        Colors.white.withValues(alpha: 0.16),
                                    valueColor:
                                        const AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                Text(
                                  _statusTextForProgress(progressValue),
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.8),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    // Version footer
                    FadeTransition(
                      opacity: _loaderFade,
                      child: Text(
                        'v${AppConstants.appVersion}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.48),
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulsingDots extends StatelessWidget {
  const _PulsingDots({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        final phase = (progress * 3.0 - index * 0.25) * math.pi * 2;
        final intensity = (math.sin(phase) + 1) / 2;
        final dotSize = 6.0 + (intensity * 2.5);
        final color = index == 1
            ? AppColors.accentDark.withValues(alpha: 0.65 + intensity * 0.35)
            : Colors.white.withValues(alpha: 0.42 + intensity * 0.58);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: SizedBox(
            width: 10,
            height: 10,
            child: Center(
              child: Container(
                width: dotSize,
                height: dotSize,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _SplashBackdropPainter extends CustomPainter {
  const _SplashBackdropPainter({
    required this.progress,
    required this.accentColor,
  });

  final double progress;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final topGlow = Paint()
      ..color = Colors.white.withValues(alpha: 0.045)
      ..style = PaintingStyle.fill;

    final ringPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final accentGlow = Paint()
      ..color = accentColor.withValues(alpha: 0.07)
      ..style = PaintingStyle.fill;

    final shift = progress * 18;

    canvas.drawCircle(
      Offset(size.width * 0.88, size.height * 0.14 + shift),
      size.shortestSide * 0.34,
      topGlow,
    );
    canvas.drawCircle(
      Offset(size.width * 0.88, size.height * 0.14 + shift),
      size.shortestSide * 0.44,
      ringPaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.1, size.height * 0.86 - shift),
      size.shortestSide * 0.3,
      accentGlow,
    );
    canvas.drawCircle(
      Offset(size.width * 0.1, size.height * 0.86 - shift),
      size.shortestSide * 0.42,
      ringPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _SplashBackdropPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.accentColor != accentColor;
  }
}
