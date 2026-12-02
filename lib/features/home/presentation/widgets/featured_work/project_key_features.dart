import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_colors.dart';

class ProjectKeyFeatures extends StatelessWidget {
  final List<String> features;
  final Color accentColor;
  final int maxFeatures;

  const ProjectKeyFeatures({
    super.key,
    required this.features,
    this.accentColor = AppColors.blue,
    this.maxFeatures = 3,
  });

  @override
  Widget build(BuildContext context) {
    final visibleFeatures = features.take(maxFeatures).toList();
    final foreground = Theme.of(context).colorScheme.onSurface;

    if (visibleFeatures.isEmpty) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900
            ? 3
            : constraints.maxWidth >= 600
                ? 2
                : 1;

        const spacing = 14.0;

        final cardWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'KEY FEATURES',
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Divider(
                    color: foreground.withValues(alpha: 0.1),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  '01 — ${visibleFeatures.length.toString().padLeft(2, '0')}',
                  style: TextStyle(
                    color: foreground.withValues(alpha: 0.4),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: List.generate(
                visibleFeatures.length,
                (index) => SizedBox(
                  width: cardWidth,
                  child: _FeatureCard(
                    feature: visibleFeatures[index],
                    index: index,
                    accentColor: accentColor,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FeatureCard extends StatefulWidget {
  final String feature;
  final int index;
  final Color accentColor;

  const _FeatureCard({
    required this.feature,
    required this.index,
    required this.accentColor,
  });

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool _hovered = false;

  IconData _resolveIcon(String feature) {
    final text = feature.toLowerCase();

    if (text.contains('gps') ||
        text.contains('location') ||
        text.contains('standort')) {
      return Icons.gps_fixed_rounded;
    }

    if (text.contains('map') ||
        text.contains('explor') ||
        text.contains('karte')) {
      return Icons.map_outlined;
    }

    if (text.contains('statistic') ||
        text.contains('progress') ||
        text.contains('statistik')) {
      return Icons.bar_chart_rounded;
    }

    if (text.contains('calendar') ||
        text.contains('history') ||
        text.contains('kalender')) {
      return Icons.calendar_month_outlined;
    }

    if (text.contains('architecture') || text.contains('performance')) {
      return Icons.layers_outlined;
    }

    if (text.contains('compass')) {
      return Icons.explore_outlined;
    }

    if (text.contains('mobile') || text.contains('flutter')) {
      return Icons.smartphone_rounded;
    }

    return Icons.auto_awesome_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final foreground = theme.colorScheme.onSurface;
    final accent = widget.accentColor;

    // Supports "Title: Description" and plain feature text.
    final separator = widget.feature.indexOf(':');

    final title = separator == -1
        ? widget.feature
        : widget.feature.substring(0, separator).trim();

    final description =
        separator == -1 ? '' : widget.feature.substring(separator + 1).trim();

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        constraints: const BoxConstraints(
          minHeight: 160,
        ),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: accent.withValues(
            alpha: _hovered ? 0.055 : 0.015,
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _hovered
                ? accent.withValues(alpha: 0.5)
                : foreground.withValues(alpha: 0.1),
          ),
          boxShadow: [
            if (_hovered)
              BoxShadow(
                color: accent.withValues(alpha: 0.06),
                blurRadius: 24,
                spreadRadius: 1,
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: accent.withValues(
                      alpha: _hovered ? 0.15 : 0.06,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _resolveIcon(widget.feature),
                    color: accent,
                    size: 25,
                  ),
                ),
                const Spacer(),
                Text(
                  (widget.index + 1).toString().padLeft(2, '0'),
                  style: TextStyle(
                    color: foreground.withValues(alpha: 0.25),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              title,
              style: TextStyle(
                color: foreground,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                height: 1.3,
              ),
            ),
            if (description.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                description,
                style: TextStyle(
                  color: foreground.withValues(alpha: 0.6),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
