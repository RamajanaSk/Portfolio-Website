import 'package:flutter/material.dart';

import 'package:ramajana05/core/theme/app_spacing.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class FooterLink extends StatefulWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;

  const FooterLink({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
  });

  @override
  State<FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<FooterLink> {
  bool _isHovered = false;
  bool _isFocused = false;

  bool get _isActive => _isHovered || _isFocused;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isInteractive = widget.onPressed != null;

    final color = _isActive && isInteractive
        ? colors.primary
        : colors.onSurface.withValues(alpha: 0.65);

    final content = Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xxs,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              style: AppTextStyles.bodySmall(context).copyWith(
                color: color,
              ),
              child: Text(widget.label),
            ),
          ),
          if (widget.icon != null) ...[
            AppSpacing.hXS,
            Icon(
              widget.icon,
              size: 13,
              color: color,
            ),
          ],
        ],
      ),
    );

    if (!isInteractive) {
      return content;
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _isHovered = true);
      },
      onExit: (_) {
        setState(() => _isHovered = false);
      },
      child: InkWell(
        onTap: widget.onPressed,
        onFocusChange: (focused) {
          setState(() => _isFocused = focused);
        },
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        child: content,
      ),
    );
  }
}
