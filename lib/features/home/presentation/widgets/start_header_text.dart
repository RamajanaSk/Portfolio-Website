import 'package:flutter/material.dart';

import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';
import 'package:ramajana05/core/utils/file_downloader.dart';
import 'package:ramajana05/core/widgets/text/section_header.dart';
import 'package:ramajana05/features/home/presentation/widgets/text/glitch_rolling_text.dart';
import 'package:ramajana05/l10n/app_localizations.dart';

class StartHeaderText extends StatefulWidget {
  final VoidCallback onAboutMePressed;

  const StartHeaderText({
    super.key,
    required this.onAboutMePressed,
  });

  @override
  State<StartHeaderText> createState() => _StartHeaderTextState();
}

class _StartHeaderTextState extends State<StartHeaderText>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _pulseController;

  bool _isNameHovered = false;
  bool _isNameFocused = false;

  bool get _isNameActive => _isNameHovered || _isNameFocused;

  static const _hoverDuration = Duration(milliseconds: 220);

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final reduceMotion = MediaQuery.of(context).disableAnimations;

    if (reduceMotion) {
      _entranceController.value = 1;
      _pulseController.stop();
      _pulseController.value = 1;
    } else {
      _entranceController.forward();

      if (!_pulseController.isAnimating) {
        _pulseController.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;

        final headlineSize =
            (constraints.maxWidth * 0.135).clamp(44.0, 100.0).toDouble();

        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 8 : 24,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // ========================================
              // ORIGINAL EYEBROW
              // ========================================

              _reveal(
                start: 0.0,
                end: 0.35,
                child: const SectionHeader(
                  number: '01',
                  title: 'INTRODUCTION',
                  accentColor: AppColors.pink,
                ),
              ),

              SizedBox(height: isMobile ? 16 : 24),

              // ========================================
              // HEADLINE
              // ========================================

              _reveal(
                start: 0.10,
                end: 0.50,
                child: GlitchRollingText(
                  words: [
                    context.l10n.mobile.toUpperCase(),
                    'CREATIVE',
                    'FULLSTACK',
                    'CURIOUS',
                    'VERSATILE',
                  ],
                  height: headlineSize * 1.15,
                  displayDuration: const Duration(milliseconds: 2500),
                  transitionDuration: const Duration(milliseconds: 600),
                  accentColor: const Color(0xFFC12676),
                  secondaryColor: const Color(0xFF39D9DF),
                  textBuilder: (word) => _buildHeadlineLine(
                    context,
                    word,
                    headlineSize,
                  ),
                ),
              ),

              _reveal(
                start: 0.20,
                end: 0.60,
                child: _buildHeadlineLine(
                  context,
                  context.l10n.developer.toUpperCase(),
                  headlineSize,
                  showAccent: true,
                ),
              ),

              SizedBox(height: isMobile ? 20 : 28),

              // ========================================
              // INTERACTIVE NAME
              // ========================================

              _reveal(
                start: 0.30,
                end: 0.70,
                child: _buildInteractiveName(
                  context,
                  isMobile,
                ),
              ),

              SizedBox(height: isMobile ? 20 : 28),

              // ========================================
              // DESCRIPTION
              // ========================================

              _reveal(
                start: 0.40,
                end: 0.80,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 480,
                  ),
                  child: Text(
                    context.l10n.heroSubDescription,
                    style: AppTextStyles.description(context).copyWith(
                      fontSize: isMobile ? 15 : 17,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                      height: 1.6,
                      color: colors.onSurface.withValues(
                        alpha: 0.65,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: isMobile ? 24 : 32),

              // ========================================
              // ACTIONS
              // ========================================

              _reveal(
                start: 0.50,
                end: 1.0,
                child: _buildActionButtons(context),
              ),
            ],
          ),
        );
      },
    );
  }

  // ================================================
  // STAGGERED ENTRANCE ANIMATION
  // ================================================

  Widget _reveal({
    required double start,
    required double end,
    required Widget child,
  }) {
    final animation = _entranceController.drive(
      CurveTween(
        curve: Interval(
          start,
          end,
          curve: Curves.easeOutCubic,
        ),
      ),
    );

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: animation.drive(
          Tween<Offset>(
            begin: const Offset(0, 0.15),
            end: Offset.zero,
          ),
        ),
        child: child,
      ),
    );
  }

  // ================================================
  // HEADLINE
  // ================================================

  Widget _buildHeadlineLine(
    BuildContext context,
    String text,
    double fontSize, {
    bool showAccent = false,
  }) {
    final colors = Theme.of(context).colorScheme;

    final style = AppTextStyles.name(context).copyWith(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      letterSpacing: -fontSize * 0.04,
      height: 1.05,
      color: colors.onSurface,
    );

    return SizedBox(
      width: double.infinity,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: style,
            ),
            if (showAccent)
              FadeTransition(
                opacity: _pulseController.drive(
                  Tween<double>(
                    begin: 0.65,
                    end: 1.0,
                  ),
                ),
                child: Text(
                  '.',
                  style: style.copyWith(
                    color: AppColors.pink,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ================================================
  // INTERACTIVE NAME
  // ================================================

  Widget _buildInteractiveName(
    BuildContext context,
    bool isMobile,
  ) {
    final colors = Theme.of(context).colorScheme;

    final active = _isNameActive;

    final nameColor = active ? AppColors.pink : colors.onSurface;

    final reduceMotion = MediaQuery.of(context).disableAnimations;

    final duration = reduceMotion ? Duration.zero : _hoverDuration;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _isNameHovered = true);
      },
      onExit: (_) {
        setState(() => _isNameHovered = false);
      },
      child: TextButton(
        onPressed: widget.onAboutMePressed,
        onFocusChange: (focused) {
          setState(() => _isNameFocused = focused);
        },
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            vertical: 6,
          ),
          alignment: Alignment.centerLeft,
          foregroundColor: nameColor,
          overlayColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // NAME + ARROW

            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: AnimatedDefaultTextStyle(
                    duration: duration,
                    curve: Curves.easeOutCubic,
                    style: TextStyle(
                      fontSize: isMobile ? 21 : 30,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.5,
                      color: nameColor,
                    ),
                    child: const Text(
                      'Ramajana Skopljak',
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                AnimatedContainer(
                  duration: duration,
                  curve: Curves.easeOutCubic,
                  width: isMobile ? 32 : 38,
                  height: isMobile ? 32 : 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: active
                        ? AppColors.pink
                        : AppColors.pink.withValues(
                            alpha: 0.04,
                          ),
                  ),
                  child: Center(
                    child: AnimatedSlide(
                      duration: duration,
                      curve: Curves.easeOutCubic,
                      offset: active ? const Offset(0.10, -0.10) : Offset.zero,
                      child: Icon(
                        Icons.arrow_outward_rounded,
                        size: 19,
                        color:
                            active ? const Color(0xFF101010) : AppColors.pink,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // ANIMATED UNDERLINE

            AnimatedContainer(
              duration: duration,
              curve: Curves.easeOutCubic,
              width: active ? (isMobile ? 140 : 220) : 32,
              height: 1.5,
              decoration: BoxDecoration(
                color: AppColors.pink.withValues(
                  alpha: active ? 1 : 0.6,
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            const SizedBox(height: 9),

            // SUBTLE ABOUT ME LABEL

            AnimatedDefaultTextStyle(
              duration: duration,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.5,
                color: active
                    ? colors.onSurface
                    : colors.onSurface.withValues(
                        alpha: 0.55,
                      ),
              ),
              child: const Text(
                'Discover the person behind the code',
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================================================
  // ACTION BUTTONS
  // ================================================

  Widget _buildActionButtons(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Wrap(
      spacing: 16,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        // PRIMARY — PORTFOLIO

        FilledButton.icon(
          onPressed: () {
            FileDownloader.openAsset(
              assetPath: 'assets/pdfs/software_portfolio.pdf',
            );
          },
          iconAlignment: IconAlignment.end,
          icon: const Icon(
            Icons.arrow_outward_rounded,
            size: 18,
          ),
          label: Text(l10n.viewPortfolio),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.pink,
            foregroundColor: const Color(0xFF101010),
            minimumSize: const Size(0, 48),
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 14,
            ),
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.1,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ),

        // SECONDARY — CV

        TextButton.icon(
          onPressed: () {
            FileDownloader.downloadAsset(
              assetPath: 'assets/pdfs/cv.pdf',
              fileName: 'Ramajana_Skopljak_CV.pdf',
            );
          },
          iconAlignment: IconAlignment.end,
          icon: const Icon(
            Icons.download_rounded,
            size: 18,
          ),
          label: Text(l10n.downloadCV),
          style: TextButton.styleFrom(
            foregroundColor: colors.onSurface,
            minimumSize: const Size(0, 48),
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ),
      ],
    );
  }
}
