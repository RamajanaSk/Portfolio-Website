import 'package:flutter/material.dart';
import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';
import 'package:ramajana05/core/widgets/social_links_row.dart';
import 'package:ramajana05/features/contact/widget/contact_item.dart';

class ContactInformation extends StatelessWidget {
  final bool isMobile;

  const ContactInformation({
    super.key,
    required this.isMobile,
  });

  static const LinearGradient _headlineGradient = LinearGradient(
    colors: [
      Color(0xFFFF2D95),
      Color(0xFF8A2BE2),
      Color(0xFF00CFFF),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final foreground = Theme.of(context).colorScheme.onSurface;
    final l10n = context.l10n;

    final headlineStyle = TextStyle(
      fontSize: isMobile ? 42 : 62,
      height: .95,
      fontWeight: FontWeight.w900,
      letterSpacing: -2,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.letsBuild.toUpperCase(),
          style: headlineStyle,
        ),
        const SizedBox(height: 6),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: _headlineGradient.createShader,
          child: Text(
            l10n.something.toUpperCase(),
            style: headlineStyle,
          ),
        ),
        const SizedBox(height: 30),
        ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 480,
          ),
          child: Text(
            l10n.letsBuildSomethingGreat,
            style: AppTextStyles.bodyMedium(context).copyWith(
              color: foreground.withValues(alpha: .48),
            ),
          ),
        ),
        const SizedBox(height: 50),
        const ContactItem(
          icon: Icons.email_outlined,
          label: 'EMAIL',
          value: 'ramajana1205@aol.com',
        ),
        const SizedBox(height: 24),
        ContactItem(
          icon: Icons.location_on_outlined,
          label: l10n.location.toUpperCase(),
          value: l10n.stuttgartGermany,
        ),
        const SizedBox(height: 40),
        Container(
          width: 50,
          height: 1,
          color: foreground.withValues(alpha: .1),
        ),
        const SizedBox(height: 30),
        const SocialLinksRow(),
      ],
    );
  }
}
