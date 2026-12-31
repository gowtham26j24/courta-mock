import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/data/courta_data.dart';
import '../models/learning_item.dart';
import '../theme/app_colors.dart';
import '../widgets/responsive_center.dart';

/// Interactive flashcards showing a court term on the front and meaning on back.
class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen>
    with SingleTickerProviderStateMixin {
  late final List<LearningEntry> _cards;
  late final AnimationController _flipController;
  int _currentIndex = 0;
  bool _isFront = true;

  @override
  void initState() {
    super.initState();
    _cards = CourtaData.entriesForCategory(CourtaData.legalTermsId);
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _flipCard() {
    if (_isFront) {
      _flipController.forward();
    } else {
      _flipController.reverse();
    }
    setState(() => _isFront = !_isFront);
  }

  void _goToCard(int index) {
    if (index < 0 || index >= _cards.length) return;
    _flipController.value = 0;
    setState(() {
      _currentIndex = index;
      _isFront = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final card = _cards[_currentIndex];
    final progress = (_currentIndex + 1) / _cards.length;
    final accent = AppColors.resolveAccent(
      AppColors.secondary,
      theme.brightness,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Flashcards')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveCenter(
            maxWidth: 680,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Card ${_currentIndex + 1} of ${_cards.length}',
                      style: theme.textTheme.labelLarge?.copyWith(color: accent),
                    ),
                    Text(
                      _isFront ? 'Front: Term' : 'Back: Meaning',
                      style: theme.textTheme.labelMedium,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: colors.outlineVariant,
                    valueColor: AlwaysStoppedAnimation<Color>(accent),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),

                // Flippable card
                GestureDetector(
                  onTap: _flipCard,
                  child: AnimatedBuilder(
                    animation: _flipController,
                    builder: (context, _) {
                      final angle = _flipController.value * math.pi;
                      final showBack = angle > (math.pi / 2);

                      return Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.0012)
                          ..rotateY(angle),
                        child: showBack
                            ? Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.rotationY(math.pi),
                                child: _FlashcardFace(
                                  badge: 'MEANING',
                                  title: card.title,
                                  body: card.description,
                                  footer: card.example,
                                  accentColor: accent,
                                  isBack: true,
                                ),
                              )
                            : _FlashcardFace(
                                badge: card.tag.toUpperCase(),
                                title: card.title,
                                body: 'Tap the card or press Flip to reveal its plain-language meaning.',
                                footer: null,
                                accentColor: accent,
                                isBack: false,
                              ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),

                // Flip button
                FilledButton.icon(
                  onPressed: _flipCard,
                  icon: const Icon(Icons.flip_rounded, size: 18),
                  label: Text(_isFront ? 'Flip Card' : 'Show Term'),
                ),
                const SizedBox(height: AppSpacing.sm),

                // Previous / Next controls
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _currentIndex > 0
                            ? () => _goToCard(_currentIndex - 1)
                            : null,
                        icon: const Icon(Icons.arrow_back_rounded, size: 18),
                        label: const Text('Previous'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _currentIndex < _cards.length - 1
                            ? () => _goToCard(_currentIndex + 1)
                            : null,
                        iconAlignment: IconAlignment.end,
                        icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                        label: const Text('Next'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FlashcardFace extends StatelessWidget {
  const _FlashcardFace({
    required this.badge,
    required this.title,
    required this.body,
    required this.footer,
    required this.accentColor,
    required this.isBack,
  });

  final String badge;
  final String title;
  final String body;
  final String? footer;
  final Color accentColor;
  final bool isBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        side: BorderSide(
          color: accentColor.withValues(alpha: isBack ? 0.55 : 0.25),
          width: isBack ? 1.6 : 1.0,
        ),
      ),
      child: Container(
        constraints: const BoxConstraints(minHeight: 280),
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xxs + 1,
              ),
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Text(
                badge,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: accentColor,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.9,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              title,
              style: isBack
                  ? theme.textTheme.titleLarge
                  : theme.textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              body,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: isBack ? colors.onSurface : colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (footer != null) ...[
              const SizedBox(height: AppSpacing.lg),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: colors.outlineVariant.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Text(
                  'Example: $footer',
                  style: theme.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
