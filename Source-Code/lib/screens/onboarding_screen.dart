import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/app_localizations.dart';
import '../widgets/language_selector.dart';

/// Three-slide introduction flow shown before the main RainWater app shell.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onComplete,
  });

  /// Preference key storing whether the user has finished onboarding.
  static const String storageKey = 'has_completed_onboarding';

  /// Called when the user finishes onboarding via Skip or Get Started.
  final VoidCallback onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static List<_OnboardingSlide> _buildSlides(AppLocalizations l10n) => [
    _OnboardingSlide(
      badge: l10n.slide1Badge,
      badgeIcon: Icons.water_drop_rounded,
      title: l10n.slide1Title,
      description: l10n.slide1Description,
      highlights: [
        _SlideHighlight(Icons.roofing_rounded, l10n.slide1Highlight1),
        _SlideHighlight(Icons.offline_bolt_rounded, l10n.slide1Highlight2),
      ],
      lightAccent: const Color(0xFF0E7C86),
      lightSecondary: const Color(0xFF39B2B8),
      darkAccent: const Color(0xFF4CC9CF),
      darkSecondary: const Color(0xFF1F8A91),
      illustration: _SlideIllustration.capture,
    ),
    _OnboardingSlide(
      badge: l10n.slide2Badge,
      badgeIcon: Icons.tune_rounded,
      title: l10n.slide2Title,
      description: l10n.slide2Description,
      highlights: [
        _SlideHighlight(Icons.storage_rounded, l10n.slide2Highlight1),
        _SlideHighlight(Icons.science_rounded, l10n.slide2Highlight2),
      ],
      lightAccent: const Color(0xFF1B6CA8),
      lightSecondary: const Color(0xFF4FA3D9),
      darkAccent: const Color(0xFF6AB8F0),
      darkSecondary: const Color(0xFF2874A8),
      illustration: _SlideIllustration.sizing,
    ),
    _OnboardingSlide(
      badge: l10n.slide3Badge,
      badgeIcon: Icons.eco_rounded,
      title: l10n.slide3Title,
      description: l10n.slide3Description,
      highlights: [
        _SlideHighlight(Icons.history_rounded, l10n.slide3Highlight1),
        _SlideHighlight(Icons.menu_book_rounded, l10n.slide3Highlight2),
      ],
      lightAccent: const Color(0xFF1E8465),
      lightSecondary: const Color(0xFF4DBE95),
      darkAccent: const Color(0xFF5ED4A8),
      darkSecondary: const Color(0xFF258768),
      illustration: _SlideIllustration.impact,
    ),
  ];

  static const int _slideCount = 3;

  final PageController _pageController = PageController();
  int _currentPage = 0;
  double _pageOffset = 0;

  bool get _isLastSlide => _currentPage == _slideCount - 1;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_pageController.hasClients) return;
    final page = _pageController.page ?? _currentPage.toDouble();
    if ((page - _pageOffset).abs() > 0.001) {
      setState(() => _pageOffset = page);
    }
  }

  @override
  void dispose() {
    _pageController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _handleNext() {
    if (_isLastSlide) {
      widget.onComplete();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  void _jumpToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
    );
  }

  Color _interpolateAccent(List<_OnboardingSlide> slides, Brightness brightness) {
    final lower = _pageOffset.floor().clamp(0, slides.length - 1);
    final upper = _pageOffset.ceil().clamp(0, slides.length - 1);
    final t = (_pageOffset - lower).clamp(0.0, 1.0);
    return Color.lerp(
      slides[lower].accentFor(brightness),
      slides[upper].accentFor(brightness),
      t,
    )!;
  }

  Color _interpolateSecondary(List<_OnboardingSlide> slides, Brightness brightness) {
    final lower = _pageOffset.floor().clamp(0, slides.length - 1);
    final upper = _pageOffset.ceil().clamp(0, slides.length - 1);
    final t = (_pageOffset - lower).clamp(0.0, 1.0);
    return Color.lerp(
      slides[lower].secondaryFor(brightness),
      slides[upper].secondaryFor(brightness),
      t,
    )!;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final brightness = theme.brightness;
    final isDark = brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final slides = _buildSlides(l10n);
    final accent = _interpolateAccent(slides, brightness);
    final secondary = _interpolateSecondary(slides, brightness);

    return Scaffold(
      body: Stack(
        children: [
          _AnimatedBackdrop(
            accent: accent,
            secondary: secondary,
            isDark: isDark,
            progress: _pageOffset / (slides.length - 1),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 12, 4),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [accent, secondary],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: accent.withValues(alpha: isDark ? 0.35 : 0.25),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.water_drop_rounded,
                              size: 19,
                              color: isDark ? const Color(0xFF0A1416) : Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              l10n.appName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          const LanguageButton(),
                          const SizedBox(width: 2),
                          AnimatedOpacity(
                            opacity: _isLastSlide ? 0.0 : 1.0,
                            duration: const Duration(milliseconds: 220),
                            child: IgnorePointer(
                              ignoring: _isLastSlide,
                              child: TextButton(
                                onPressed: widget.onComplete,
                                style: TextButton.styleFrom(
                                  foregroundColor: colors.onSurfaceVariant,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),
                                  minimumSize: const Size(48, 40),
                                  shape: const StadiumBorder(),
                                ),
                                child: Text(
                                  l10n.skip,
                                  style: const TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        physics: const BouncingScrollPhysics(),
                        itemCount: slides.length,
                        onPageChanged: (index) => setState(() => _currentPage = index),
                        itemBuilder: (context, index) {
                          final delta = (_pageOffset - index).clamp(-1.0, 1.0);
                          return _SlidePage(
                            slide: slides[index],
                            delta: delta,
                            isDark: isDark,
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(slides.length, (index) {
                              final selected = index == _currentPage;
                              return Semantics(
                                button: true,
                                selected: selected,
                                label: l10n.slideSemanticLabel(index + 1, slides.length),
                                child: GestureDetector(
                                  onTap: () => _jumpToPage(index),
                                  behavior: HitTestBehavior.opaque,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 8,
                                    ),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 280),
                                      curve: Curves.easeOutCubic,
                                      width: selected ? 30 : 9,
                                      height: 9,
                                      decoration: BoxDecoration(
                                        color: selected
                                            ? accent
                                            : colors.onSurface.withValues(
                                                alpha: isDark ? 0.22 : 0.16,
                                              ),
                                        borderRadius: BorderRadius.circular(999),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [accent, secondary],
                                ),
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: accent.withValues(alpha: isDark ? 0.30 : 0.28),
                                    blurRadius: 18,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: FilledButton(
                                onPressed: _handleNext,
                                style: FilledButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  surfaceTintColor: Colors.transparent,
                                  foregroundColor:
                                      isDark ? const Color(0xFF0A1416) : Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                ),
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 240),
                                  transitionBuilder: (child, animation) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: SlideTransition(
                                        position: Tween<Offset>(
                                          begin: const Offset(0.0, 0.25),
                                          end: Offset.zero,
                                        ).animate(animation),
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: _isLastSlide
                                      ? Row(
                                          key: ValueKey('get_started_${l10n.languageCode}'),
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                l10n.getStarted,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w800,
                                                  letterSpacing: 0.2,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            const Icon(Icons.arrow_forward_rounded, size: 20),
                                          ],
                                        )
                                      : Row(
                                          key: ValueKey('next_${l10n.languageCode}'),
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                l10n.next,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w800,
                                                  letterSpacing: 0.2,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            const Icon(Icons.arrow_forward_rounded, size: 20),
                                          ],
                                        ),
                                ),
                              ),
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
        ],
      ),
    );
  }
}

class _AnimatedBackdrop extends StatelessWidget {
  const _AnimatedBackdrop({
    required this.accent,
    required this.secondary,
    required this.isDark,
    required this.progress,
  });

  final Color accent;
  final Color secondary;
  final bool isDark;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final base = isDark ? const Color(0xFF0E1516) : const Color(0xFFF6FAFA);

    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.alphaBlend(accent.withValues(alpha: isDark ? 0.16 : 0.08), base),
              base,
              Color.alphaBlend(secondary.withValues(alpha: isDark ? 0.10 : 0.05), base),
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -90,
              right: -70 + (progress * 40),
              child: _GlowOrb(
                size: 260,
                color: accent.withValues(alpha: isDark ? 0.18 : 0.12),
              ),
            ),
            Positioned(
              bottom: 60,
              left: -100 + (progress * 30),
              child: _GlowOrb(
                size: 230,
                color: secondary.withValues(alpha: isDark ? 0.14 : 0.10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    );
  }
}

class _SlidePage extends StatelessWidget {
  const _SlidePage({
    required this.slide,
    required this.delta,
    required this.isDark,
  });

  final _OnboardingSlide slide;
  final double delta;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final brightness = theme.brightness;
    final accent = slide.accentFor(brightness);
    final secondary = slide.secondaryFor(brightness);
    final absDelta = delta.abs();
    final scale = 1.0 - (absDelta * 0.08);
    final opacity = (1.0 - (absDelta * 0.45)).clamp(0.0, 1.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxHeight < 460;
        final artworkSize = compact ? 185.0 : math.min(constraints.maxWidth * 0.68, 268.0);

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(
            horizontal: 24,
            vertical: compact ? 8 : 16,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: math.max(0.0, constraints.maxHeight - (compact ? 16.0 : 32.0)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Opacity(
                  opacity: opacity,
                  child: Transform.translate(
                    offset: Offset(delta * 26, absDelta * 10),
                    child: Transform.scale(
                      scale: scale,
                      child: _IllustrationFrame(
                        size: artworkSize,
                        accent: accent,
                        secondary: secondary,
                        isDark: isDark,
                        type: slide.illustration,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: compact ? 20 : 32),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: isDark ? 0.18 : 0.10),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: accent.withValues(alpha: isDark ? 0.34 : 0.22),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(slide.badgeIcon, size: 14, color: accent),
                      const SizedBox(width: 6),
                      Text(
                        slide.badge,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.0,
                          color: accent,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: compact ? 12 : 16),
                Text(
                  slide.title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.14,
                    letterSpacing: -0.6,
                    fontSize: compact ? 26 : 31,
                  ),
                ),
                const SizedBox(height: 12),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 360),
                  child: Text(
                    slide.description,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.5,
                      fontSize: compact ? 14 : 15.5,
                    ),
                  ),
                ),
                SizedBox(height: compact ? 16 : 22),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 8,
                  children: slide.highlights
                      .map(
                        (item) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? colors.surfaceContainerHigh.withValues(alpha: 0.72)
                                : Colors.white.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: accent.withValues(alpha: isDark ? 0.20 : 0.14),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: isDark ? 0.18 : 0.04),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(item.icon, size: 16, color: accent),
                              const SizedBox(width: 6),
                              Text(
                                item.label,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _IllustrationFrame extends StatelessWidget {
  const _IllustrationFrame({
    required this.size,
    required this.accent,
    required this.secondary,
    required this.isDark,
    required this.type,
  });

  final double size;
  final Color accent;
  final Color secondary;
  final bool isDark;
  final _SlideIllustration type;

  @override
  Widget build(BuildContext context) {
    final surface = isDark ? const Color(0xFF162123) : Colors.white;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            accent.withValues(alpha: isDark ? 0.22 : 0.16),
            secondary.withValues(alpha: isDark ? 0.06 : 0.05),
          ],
        ),
        border: Border.all(
          color: accent.withValues(alpha: isDark ? 0.28 : 0.16),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: isDark ? 0.22 : 0.16),
            blurRadius: 34,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: size * 0.80,
          height: size * 0.80,
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(size * 0.18),
            border: Border.all(
              color: accent.withValues(alpha: isDark ? 0.22 : 0.10),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.30 : 0.06),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(size * 0.18),
            child: CustomPaint(
              painter: _OnboardingArtworkPainter(
                type: type,
                accent: accent,
                secondary: secondary,
                isDark: isDark,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingArtworkPainter extends CustomPainter {
  const _OnboardingArtworkPainter({
    required this.type,
    required this.accent,
    required this.secondary,
    required this.isDark,
  });

  final _SlideIllustration type;
  final Color accent;
  final Color secondary;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    switch (type) {
      case _SlideIllustration.capture:
        _paintCapture(canvas, size);
      case _SlideIllustration.sizing:
        _paintSizing(canvas, size);
      case _SlideIllustration.impact:
        _paintImpact(canvas, size);
    }
  }

  void _paintCapture(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft sky halo
    final skyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          secondary.withValues(alpha: isDark ? 0.22 : 0.16),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h * 0.65));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), skyPaint);

    // Stylized cloud
    final cloudPaint = Paint()
      ..color = isDark ? Colors.white.withValues(alpha: 0.18) : secondary.withValues(alpha: 0.28);
    canvas.drawCircle(Offset(w * 0.34, h * 0.24), w * 0.085, cloudPaint);
    canvas.drawCircle(Offset(w * 0.46, h * 0.21), w * 0.105, cloudPaint);
    canvas.drawCircle(Offset(w * 0.59, h * 0.245), w * 0.08, cloudPaint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.26, h * 0.24, w * 0.41, h * 0.085),
        Radius.circular(w * 0.05),
      ),
      cloudPaint,
    );

    // Falling raindrops
    final dropPaint = Paint()..color = accent;
    final dropCoords = [
      Offset(w * 0.33, h * 0.39),
      Offset(w * 0.48, h * 0.37),
      Offset(w * 0.61, h * 0.41),
      Offset(w * 0.40, h * 0.46),
      Offset(w * 0.54, h * 0.48),
    ];
    for (final pt in dropCoords) {
      _drawDrop(canvas, pt, w * 0.032, dropPaint);
    }

    // House body
    final houseColor = isDark ? const Color(0xFF223336) : const Color(0xFFE7F4F4);
    final houseRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.24, h * 0.60, w * 0.42, h * 0.24),
      Radius.circular(w * 0.03),
    );
    canvas.drawRRect(houseRect, Paint()..color = houseColor);

    // Window
    final winPaint = Paint()..color = secondary.withValues(alpha: isDark ? 0.5 : 0.45);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.30, h * 0.66, w * 0.11, h * 0.09),
        Radius.circular(w * 0.015),
      ),
      winPaint,
    );

    // Door
    final doorPaint = Paint()..color = accent.withValues(alpha: 0.72);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.48, h * 0.68, w * 0.10, h * 0.16),
        Radius.circular(w * 0.02),
      ),
      doorPaint,
    );

    // Slanted roof
    final roofPath = Path()
      ..moveTo(w * 0.18, h * 0.62)
      ..lineTo(w * 0.45, h * 0.47)
      ..lineTo(w * 0.72, h * 0.62)
      ..close();
    canvas.drawPath(
      roofPath,
      Paint()
        ..shader = LinearGradient(
          colors: [accent, secondary],
        ).createShader(Rect.fromLTWH(w * 0.18, h * 0.47, w * 0.54, h * 0.15)),
    );

    // Gutter pipe to storage tank
    final pipePaint = Paint()
      ..color = isDark ? Colors.white30 : accent.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.024
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final pipePath = Path()
      ..moveTo(w * 0.69, h * 0.615)
      ..lineTo(w * 0.76, h * 0.615)
      ..lineTo(w * 0.76, h * 0.68);
    canvas.drawPath(pipePath, pipePaint);

    // Mini rainwater tank
    final tankRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.68, h * 0.67, w * 0.18, h * 0.17),
      Radius.circular(w * 0.03),
    );
    canvas.drawRRect(
      tankRect,
      Paint()..color = isDark ? const Color(0xFF1A292C) : const Color(0xFFD9EEF0),
    );
    final tankWaterRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.695, h * 0.735, w * 0.15, h * 0.09),
      Radius.circular(w * 0.02),
    );
    canvas.drawRRect(
      tankWaterRect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [secondary, accent],
        ).createShader(tankWaterRect.outerRect),
    );
    canvas.drawRRect(
      tankRect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = accent.withValues(alpha: 0.55),
    );

    // Ground line
    canvas.drawLine(
      Offset(w * 0.14, h * 0.845),
      Offset(w * 0.88, h * 0.845),
      Paint()
        ..color = accent.withValues(alpha: 0.25)
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );
  }

  void _paintSizing(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Background concentric rings
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = accent.withValues(alpha: isDark ? 0.14 : 0.10);
    canvas.drawCircle(Offset(w * 0.5, h * 0.5), w * 0.42, ringPaint);
    canvas.drawCircle(Offset(w * 0.5, h * 0.5), w * 0.34, ringPaint);

    // Main water tank silhouette
    final tankOuter = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.24, h * 0.24, w * 0.42, h * 0.56),
      Radius.circular(w * 0.06),
    );
    canvas.drawRRect(
      tankOuter,
      Paint()..color = isDark ? const Color(0xFF1A2932) : const Color(0xFFEAF4FB),
    );

    // Clipped water fill with wave crest
    canvas.save();
    canvas.clipRRect(tankOuter);
    final wavePath = Path()
      ..moveTo(w * 0.22, h * 0.48)
      ..quadraticBezierTo(w * 0.34, h * 0.43, w * 0.45, h * 0.48)
      ..quadraticBezierTo(w * 0.56, h * 0.53, w * 0.68, h * 0.47)
      ..lineTo(w * 0.68, h * 0.82)
      ..lineTo(w * 0.22, h * 0.82)
      ..close();
    canvas.drawPath(
      wavePath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [secondary, accent],
        ).createShader(Rect.fromLTWH(w * 0.24, h * 0.45, w * 0.42, h * 0.35)),
    );
    // Subtle bubbles inside tank
    final bubblePaint = Paint()..color = Colors.white.withValues(alpha: 0.32);
    canvas.drawCircle(Offset(w * 0.36, h * 0.66), w * 0.022, bubblePaint);
    canvas.drawCircle(Offset(w * 0.52, h * 0.60), w * 0.017, bubblePaint);
    canvas.drawCircle(Offset(w * 0.46, h * 0.72), w * 0.013, bubblePaint);
    canvas.restore();

    // Tank outline
    canvas.drawRRect(
      tankOuter,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..color = accent,
    );

    // Tank lid
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.35, h * 0.19, w * 0.20, h * 0.055),
        Radius.circular(w * 0.025),
      ),
      Paint()..color = accent,
    );

    // Measurement ruler on right side
    final rulerPaint = Paint()
      ..color = isDark ? Colors.white54 : accent.withValues(alpha: 0.65)
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    final rx = w * 0.73;
    canvas.drawLine(Offset(rx, h * 0.28), Offset(rx, h * 0.76), rulerPaint);
    for (int i = 0; i <= 4; i++) {
      final y = h * (0.28 + i * 0.12);
      final tickLen = i.isEven ? w * 0.065 : w * 0.04;
      canvas.drawLine(Offset(rx, y), Offset(rx + tickLen, y), rulerPaint);
    }

    // Highlighted capacity marker dot
    canvas.drawCircle(Offset(rx, h * 0.48), w * 0.024, Paint()..color = secondary);
    canvas.drawCircle(
      Offset(rx, h * 0.48),
      w * 0.011,
      Paint()..color = isDark ? const Color(0xFF162123) : Colors.white,
    );
  }

  void _paintImpact(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft radial aura
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.52),
      w * 0.38,
      Paint()
        ..color = secondary.withValues(alpha: isDark ? 0.14 : 0.11),
    );

    // Rising chart bars
    final barHeights = [0.20, 0.30, 0.40, 0.52];
    final barWidth = w * 0.105;
    final startX = w * 0.19;
    final baseY = h * 0.78;

    for (int i = 0; i < barHeights.length; i++) {
      final barH = h * barHeights[i];
      final x = startX + i * (barWidth + w * 0.055);
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, baseY - barH, barWidth, barH),
        Radius.circular(w * 0.03),
      );
      canvas.drawRRect(
        rect,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              accent.withValues(alpha: 0.45 + i * 0.16),
              secondary.withValues(alpha: 0.65 + i * 0.10),
            ],
          ).createShader(rect.outerRect),
      );
    }

    // Trend line across bar tops
    final trendPath = Path()
      ..moveTo(startX + barWidth * 0.5, baseY - h * 0.24)
      ..lineTo(startX + (barWidth + w * 0.055) + barWidth * 0.5, baseY - h * 0.34)
      ..lineTo(startX + 2 * (barWidth + w * 0.055) + barWidth * 0.5, baseY - h * 0.44)
      ..lineTo(startX + 3 * (barWidth + w * 0.055) + barWidth * 0.5, baseY - h * 0.56);
    canvas.drawPath(
      trendPath,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Nodes on trend line
    for (int i = 0; i < barHeights.length; i++) {
      final cx = startX + i * (barWidth + w * 0.055) + barWidth * 0.5;
      final cy = baseY - h * (barHeights[i] + 0.04);
      canvas.drawCircle(Offset(cx, cy), w * 0.022, Paint()..color = accent);
      canvas.drawCircle(
        Offset(cx, cy),
        w * 0.010,
        Paint()..color = isDark ? const Color(0xFF162123) : Colors.white,
      );
    }

    // Eco water droplet badge at top-left
    canvas.drawCircle(
      Offset(w * 0.28, h * 0.28),
      w * 0.095,
      Paint()..color = accent.withValues(alpha: isDark ? 0.26 : 0.14),
    );
    _drawDrop(canvas, Offset(w * 0.28, h * 0.285), w * 0.052, Paint()..color = accent);

    // Small decorative sparkle dots
    final dotPaint = Paint()..color = secondary.withValues(alpha: 0.65);
    canvas.drawCircle(Offset(w * 0.72, h * 0.18), w * 0.016, dotPaint);
    canvas.drawCircle(Offset(w * 0.80, h * 0.24), w * 0.011, dotPaint);
    canvas.drawCircle(Offset(w * 0.16, h * 0.42), w * 0.013, dotPaint);
  }

  void _drawDrop(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path()
      ..moveTo(center.dx, center.dy - radius * 1.45)
      ..cubicTo(
        center.dx + radius * 1.1,
        center.dy - radius * 0.2,
        center.dx + radius * 1.0,
        center.dy + radius * 0.95,
        center.dx,
        center.dy + radius * 0.95,
      )
      ..cubicTo(
        center.dx - radius * 1.0,
        center.dy + radius * 0.95,
        center.dx - radius * 1.1,
        center.dy - radius * 0.2,
        center.dx,
        center.dy - radius * 1.45,
      )
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _OnboardingArtworkPainter oldDelegate) {
    return oldDelegate.type != type ||
        oldDelegate.accent != accent ||
        oldDelegate.secondary != secondary ||
        oldDelegate.isDark != isDark;
  }
}

enum _SlideIllustration { capture, sizing, impact }

class _SlideHighlight {
  const _SlideHighlight(this.icon, this.label);

  final IconData icon;
  final String label;
}

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.badge,
    required this.badgeIcon,
    required this.title,
    required this.description,
    required this.highlights,
    required this.lightAccent,
    required this.lightSecondary,
    required this.darkAccent,
    required this.darkSecondary,
    required this.illustration,
  });

  final String badge;
  final IconData badgeIcon;
  final String title;
  final String description;
  final List<_SlideHighlight> highlights;
  final Color lightAccent;
  final Color lightSecondary;
  final Color darkAccent;
  final Color darkSecondary;
  final _SlideIllustration illustration;

  Color accentFor(Brightness brightness) =>
      brightness == Brightness.dark ? darkAccent : lightAccent;

  Color secondaryFor(Brightness brightness) =>
      brightness == Brightness.dark ? darkSecondary : lightSecondary;
}
