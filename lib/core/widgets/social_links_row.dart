import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialLinksRow extends StatelessWidget {
  const SocialLinksRow({super.key});

  Future<void> _openLink(String url) async {
    final uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
  }

  Widget _buildIcon({
    required FaIconData icon,
    required String url,
    required String tooltip,
    required Color hoverColor,
  }) {
    return _SocialIcon(
      icon: icon,
      tooltip: tooltip,
      hoverColor: hoverColor,
      onTap: () => _openLink(url),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildIcon(
            icon: FontAwesomeIcons.github,
            url: 'https://github.com/RamajanaSk',
            tooltip: 'GitHub',
            hoverColor: AppColors.gitHub),
        _buildIcon(
          icon: FontAwesomeIcons.linkedin,
          url: 'https://linkedin.com/in/RamajanaSkopljak',
          tooltip: 'LinkedIn',
          hoverColor: AppColors.linkedIn,
        ),
      ],
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final FaIconData icon;
  final String tooltip;
  final Color hoverColor;
  final VoidCallback onTap;

  const _SocialIcon({
    required this.icon,
    required this.tooltip,
    required this.hoverColor,
    required this.onTap,
  });

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _isHovered = false;

  static const _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final defaultColor =
        IconTheme.of(context).color ?? Theme.of(context).colorScheme.onSurface;

    return Tooltip(
      message: widget.tooltip,
      child: InkWell(
        onTap: widget.onTap,
        onHover: (hovered) {
          setState(() => _isHovered = hovered);
        },
        mouseCursor: SystemMouseCursors.click,
        borderRadius: BorderRadius.circular(30),
        hoverColor: Colors.transparent,
        splashColor: widget.hoverColor.withValues(alpha: 0.1),
        child: AnimatedSlide(
          duration: _duration,
          curve: Curves.easeOutCubic,
          offset: _isHovered ? const Offset(0, -0.05) : Offset.zero,
          child: AnimatedContainer(
            duration: _duration,
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.hoverColor.withValues(
                alpha: _isHovered ? 0.08 : 0,
              ),
            ),
            child: TweenAnimationBuilder<Color?>(
              duration: _duration,
              tween: ColorTween(
                end: _isHovered ? widget.hoverColor : defaultColor,
              ),
              builder: (context, color, child) {
                return FaIcon(
                  widget.icon,
                  size: 26,
                  color: color,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
