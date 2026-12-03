import 'package:flutter/material.dart';

import 'package:ramajana05/core/widgets/background/responsive_dot_grid_background.dart';
import 'package:ramajana05/core/widgets/responsive.dart/responsive_layout.dart';
import 'package:ramajana05/features/home/presentation/sections/start/start_header_picture.dart';
import 'package:ramajana05/features/home/presentation/sections/start/start_header_text.dart';
import 'package:ramajana05/features/home/presentation/widgets/hero_info_bar.dart';

class StartSection extends StatelessWidget {
  final VoidCallback onAboutMePressed;
  final VoidCallback onGitHubPressed;
  final VoidCallback onLinkedInPressed;
  final VoidCallback onScrollDown;

  const StartSection({
    super.key,
    required this.onAboutMePressed,
    required this.onGitHubPressed,
    required this.onLinkedInPressed,
    required this.onScrollDown,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: ResponsiveDotGridBackground(),
        ),
        ResponsiveLayout(
          mobile: _buildMobile(),
          desktop: _buildDesktop(),
        ),
      ],
    );
  }

  Widget _buildDesktop() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        32,
        24,
        48,
        0,
      ),
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Expanded(
                  flex: 48,
                  child: StartHeaderPicture(),
                ),
                const SizedBox(width: 48),
                Expanded(
                  flex: 52,
                  child: StartHeaderText(
                    onAboutMePressed: onAboutMePressed,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildInfoBar(),
        ],
      ),
    );
  }

  Widget _buildMobile() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 24),
          StartHeaderText(
            onAboutMePressed: onAboutMePressed,
          ),
          const SizedBox(height: 32),
          const StartHeaderPicture(),
          const SizedBox(height: 24),
          _buildInfoBar(),
        ],
      ),
    );
  }

  Widget _buildInfoBar() {
    return HeroInfoBar(
      onGitHubTap: onGitHubPressed,
      onLinkedInTap: onLinkedInPressed,
      onScrollDown: onScrollDown,
    );
  }
}
