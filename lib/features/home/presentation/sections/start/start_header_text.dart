import 'package:flutter/material.dart';

import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';
import 'package:ramajana05/core/widgets/animation/staggered_reveal.dart';
import 'package:ramajana05/core/widgets/text/section_header.dart';
import 'package:ramajana05/features/home/presentation/sections/start/widgets/start_action_buttons.dart';
import 'package:ramajana05/features/home/presentation/sections/start/widgets/start_expertise_tags.dart';
import 'package:ramajana05/features/home/presentation/sections/start/widgets/start_headline.dart';
import 'package:ramajana05/features/home/presentation/sections/start/widgets/start_interactive_name.dart';
import 'package:ramajana05/features/home/presentation/sections/start/widgets/start_professional_stats.dart';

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
    with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (MediaQuery.disableAnimationsOf(context)) {
      _entranceController.stop();
      _entranceController.value = 1;
    } else {
      _entranceController.forward();
    }
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              _reveal(
                start: 0.0,
                end: 0.30,
                child: const SectionHeader(
                  number: '01',
                  title: 'INTRODUCTION',
                  accentColor: AppColors.pink,
                ),
              ),
              SizedBox(height: isMobile ? 16 : 24),
              _reveal(
                start: 0.10,
                end: 0.50,
                child: StartHeadline(
                  fontSize: headlineSize,
                ),
              ),
              SizedBox(height: isMobile ? 20 : 28),
              _reveal(
                start: 0.40,
                end: 0.80,
                child: const StartExpertiseTags(),
              ),
              SizedBox(height: isMobile ? 20 : 28),
              _reveal(
                start: 0.50,
                end: 0.90,
                child: const StartActionButtons(),
              ),
              SizedBox(height: isMobile ? 24 : 32),
              _reveal(
                start: 0.60,
                end: 1.0,
                child: const StartProfessionalStats(
                  accentColor: AppColors.pink,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _reveal({
    required double start,
    required double end,
    required Widget child,
  }) {
    return StaggeredReveal(
      animation: _entranceController,
      start: start,
      end: end,
      child: child,
    );
  }
}
