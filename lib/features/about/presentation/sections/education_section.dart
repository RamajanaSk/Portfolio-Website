import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';
import 'package:ramajana05/features/about/data/sources/education_data.dart';
import 'package:ramajana05/features/about/presentation/componets/timeline_item.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'EDUCATION',
            style: AppTextStyles.headlineMedium(context).copyWith(
              color: textColor,
            ),
          ),
          const SizedBox(height: 30),
          ...educations.map((e) => TimelineItem(
                date: e.date,
                title: e.degree,
                subtitle: e.school,
                description: e.description,
              )),
        ],
      ),
    );
  }
}
