import 'package:flutter/material.dart';
import 'package:ramajana05/core/widgets/buttons/animated_scroll_button.dart';

import 'package:ramajana05/core/widgets/social_links_row.dart';

class HeroInfoBar extends StatelessWidget {
  final VoidCallback onGitHubTap;
  final VoidCallback onLinkedInTap;
  final VoidCallback onScrollDown;

  const HeroInfoBar({
    super.key,
    required this.onGitHubTap,
    required this.onLinkedInTap,
    required this.onScrollDown,
  });

  static const Color accent = Color(0xFFFF258F);
  static const Color textPrimary = Color(0xFFE8E5ED);
  static const Color textSecondary = Color(0xFFB5B2BD);
  static const Color labelColor = Color(0xFF85828C);
  static const Color borderColor = Color(0xFF292929);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(
            color: borderColor,
            width: 1,
          ),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 800;

          return isMobile ? _buildMobile() : _buildDesktop();
        },
      ),
    );
  }

  // ============================================
  // DESKTOP
  // ============================================

  Widget _buildDesktop() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: _buildInfo(
            label: 'CORE TECHNOLOGIES',
            value: 'Flutter · Dart · UI/UX',
          ),
        ),
        Expanded(
          child: _buildInfo(
            label: 'BASED IN',
            value: 'Stuttgart, Germany',
          ),
        ),
        const SocialLinksRow(),
        const SizedBox(width: 32),
        AnimatedScrollButton(
          onPressed: onScrollDown,
        ),
      ],
    );
  }

  // ============================================
  // MOBILE
  // ============================================

  Widget _buildMobile() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 40,
          runSpacing: 24,
          children: [
            _buildInfo(
              label: 'CORE TECHNOLOGIES',
              value: 'Flutter · Dart · UI/UX',
            ),
            _buildInfo(
              label: 'BASED IN',
              value: 'Stuttgart, Germany',
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            const SocialLinksRow(),
            const Spacer(),
            AnimatedScrollButton(
              onPressed: onScrollDown,
            ),
          ],
        ),
      ],
    );
  }

  // ============================================
  // INFORMATION
  // ============================================

  Widget _buildInfo({
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            letterSpacing: 2,
            color: labelColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: textPrimary,
          ),
        ),
      ],
    );
  }
}
