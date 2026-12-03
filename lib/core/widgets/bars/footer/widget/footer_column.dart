import 'package:flutter/material.dart';

import 'package:ramajana05/core/theme/app_spacing.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class FooterColumn extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const FooterColumn({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.labelLarge(context),
        ),
        AppSpacing.vMD,
        ...children,
      ],
    );
  }
}
