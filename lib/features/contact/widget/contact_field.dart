import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class ContactField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final int maxLines;
  final TextInputType? keyboardType;

  const ContactField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.maxLines = 1,
    this.keyboardType,
  });

  static const Color _accentColor = Color(0xFFFF2D95);
  static const double _borderRadius = 10;

  OutlineInputBorder _buildBorder({
    Color? color,
    double width = 1,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(_borderRadius),
      borderSide: color == null
          ? const BorderSide()
          : BorderSide(
              color: color,
              width: width,
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final foreground = Theme.of(context).colorScheme.onSurface;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 9),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: AppTextStyles.bodySmall(context).copyWith(
            color: foreground.withValues(alpha: .9),
          ),
          cursorColor: _accentColor,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.bodySmall(context).copyWith(
              color: foreground.withValues(alpha: .25),
            ),
            filled: true,
            fillColor: foreground.withValues(alpha: .025),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 18,
              vertical: maxLines > 1 ? 18 : 16,
            ),
            enabledBorder: _buildBorder(
              color: foreground.withValues(alpha: .08),
            ),
            focusedBorder: _buildBorder(
              color: _accentColor,
              width: 1.2,
            ),
            border: _buildBorder(),
          ),
        ),
      ],
    );
  }
}
