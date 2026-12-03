import 'package:flutter/material.dart';

import 'package:ramajana05/core/constants/app_assets.dart';
import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';
import 'package:ramajana05/core/utils/file_downloader.dart';

class StartActionButtons extends StatelessWidget {
  const StartActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _HeroActionButton(
          label: context.l10n.viewPortfolio,
          icon: Icons.arrow_outward_rounded,
          isPrimary: true,
          onPressed: () {
            FileDownloader.openAsset(
              assetPath: AppAssets.portfolio,
            );
          },
        ),
        _HeroActionButton(
          label: context.l10n.downloadCV,
          icon: Icons.download_rounded,
          onPressed: () {
            FileDownloader.downloadAsset(
              assetPath: AppAssets.cv,
              fileName: AppAssets.cvFileName,
            );
          },
        ),
      ],
    );
  }
}

class _HeroActionButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool isPrimary;

  const _HeroActionButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.isPrimary = false,
  });

  @override
  State<_HeroActionButton> createState() => _HeroActionButtonState();
}

class _HeroActionButtonState extends State<_HeroActionButton> {
  static const _duration = Duration(milliseconds: 200);
  static const _curve = Curves.easeOutCubic;

  bool _isHovered = false;
  bool _isFocused = false;

  bool get _isActive => _isHovered || _isFocused;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final duration =
        MediaQuery.disableAnimationsOf(context) ? Duration.zero : _duration;

    final backgroundColor = widget.isPrimary
        ? _isActive
            ? AppColors.pink
            : colors.onSurface
        : _isActive
            ? colors.onSurface.withValues(alpha: 0.06)
            : Colors.transparent;

    final foregroundColor = widget.isPrimary
        ? _isActive
            ? const Color(0xFF101010)
            : colors.surface
        : colors.onSurface;

    final borderColor = _isActive
        ? AppColors.pink
        : widget.isPrimary
            ? Colors.transparent
            : colors.onSurface.withValues(alpha: 0.18);

    return AnimatedContainer(
      duration: duration,
      curve: _curve,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: borderColor,
          width: 1,
        ),
      ),
      child: TextButton(
        onPressed: widget.onPressed,
        onHover: (hovered) {
          setState(() => _isHovered = hovered);
        },
        onFocusChange: (focused) {
          setState(() => _isFocused = focused);
        },
        style: TextButton.styleFrom(
          foregroundColor: foregroundColor,
          overlayColor: Colors.transparent,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedDefaultTextStyle(
              duration: duration,
              curve: _curve,
              style: AppTextStyles.labelLarge(context).copyWith(
                color: foregroundColor,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
              child: Text(widget.label),
            ),
            const SizedBox(width: 20),
            AnimatedSlide(
              duration: duration,
              curve: _curve,
              offset: _isActive
                  ? widget.isPrimary
                      ? const Offset(0.12, -0.12)
                      : const Offset(0, 0.12)
                  : Offset.zero,
              child: Icon(
                widget.icon,
                size: 18,
                color: !widget.isPrimary && _isActive
                    ? AppColors.pink
                    : foregroundColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
