import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';
import 'package:ramajana05/core/utils/app_responsive.dart';
import 'package:ramajana05/core/widgets/buttons/project_button.dart';

class ProjectCtaContent extends StatelessWidget {
  final Color accent;
  final VoidCallback? onGithubPressed;
  final VoidCallback? onDemoPressed;

  const ProjectCtaContent({
    super.key,
    required this.accent,
    this.onGithubPressed,
    this.onDemoPressed,
  });

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = AppResponsive.fluidValue(
      context,
      min: 24,
      max: 80,
    );

    final verticalPadding = AppResponsive.fluidValue(
      context,
      min: 64,
      max: 96,
    );

    final titleStyle = AppTextStyles.displayMedium(context);

    final hasActions = onDemoPressed != null || onGithubPressed != null;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _SectionLabel(accent: accent),
              const SizedBox(height: 32),
              Text(
                'Don\'t just read about it.',
                textAlign: TextAlign.center,
                style: titleStyle,
              ),
              const SizedBox(height: 8),
              Text(
                'Experience it.',
                textAlign: TextAlign.center,
                style: titleStyle.copyWith(
                  color: accent,
                ),
              ),
              const SizedBox(height: 24),
              ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 570,
                ),
                child: Text(
                  'Explore the code, try the project yourself, '
                  'or take a closer look at how it was built.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium(context),
                ),
              ),
              if (hasActions) ...[
                const SizedBox(height: 40),
                _ProjectCtaActions(
                  accent: accent,
                  onDemoPressed: onDemoPressed,
                  onGithubPressed: onGithubPressed,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final Color accent;

  const _SectionLabel({
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final line = SizedBox(
      width: 24,
      child: Divider(
        height: 1,
        thickness: 1,
        color: accent,
      ),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        line,
        const SizedBox(width: 8),
        Text(
          'TRY IT YOURSELF',
          style: AppTextStyles.labelSmall(context).copyWith(
            color: accent,
          ),
        ),
        const SizedBox(width: 8),
        line,
      ],
    );
  }
}

class _ProjectCtaActions extends StatelessWidget {
  final Color accent;
  final VoidCallback? onGithubPressed;
  final VoidCallback? onDemoPressed;

  const _ProjectCtaActions({
    required this.accent,
    this.onGithubPressed,
    this.onDemoPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 16,
      runSpacing: 16,
      children: [
        if (onDemoPressed != null)
          ProjectButton(
            text: 'TRY THE PROJECT',
            icon: Icons.arrow_outward_rounded,
            accent: accent,
            filled: true,
            onPressed: onDemoPressed!,
          ),
        if (onGithubPressed != null)
          ProjectButton(
            text: 'VIEW SOURCE',
            icon: Icons.code_rounded,
            accent: accent,
            filled: false,
            onPressed: onGithubPressed!,
          ),
      ],
    );
  }
}
