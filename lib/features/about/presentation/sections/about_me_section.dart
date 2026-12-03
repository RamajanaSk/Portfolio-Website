import 'package:flutter/material.dart';
import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';
import 'package:ramajana05/core/utils/file_downloader.dart';
import 'package:ramajana05/core/widgets/minimal_action.dart';

class AboutMeSection extends StatelessWidget {
  const AboutMeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 100,
        vertical: 50,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              "me_cv.png",
              width: 340,
              height: 440,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          const SizedBox(width: 100),
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 760,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 36),
                  Text(
                    context.l10n.role,
                    style: AppTextStyles.displayLarge(context).copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'I build modern mobile applications with a focus on clean UI, '
                    'immersive experiences and scalable architecture. My background '
                    'combines Flutter, Fullstack Development and creative technologies '
                    'such as Unity and VR.',
                    style: AppTextStyles.bodyLarge(context).copyWith(
                      color: Colors.white.withValues(alpha: 0.72),
                    ),
                  ),
                  const SizedBox(height: 42),
                  Row(
                    children: [
                      Wrap(
                        spacing: 34,
                        runSpacing: 20,
                        children: [
                          MinimalAction(
                            icon: Icons.download_rounded,
                            text: context.l10n.downloadCV,
                            onTap: () {
                              FileDownloader.downloadAsset(
                                assetPath: 'pdfs/cv.pdf',
                                fileName: 'Ramajana_Skopljak_CV.pdf',
                              );
                              //FileDownloader.openAsset(
                              //assetPath: 'pdfs/cv.pdf',
                              //);
                            },
                          ),
                          MinimalAction(
                            icon: Icons.arrow_outward_rounded,
                            text: context.l10n.viewPortfolio,
                            onTap: () {
                              FileDownloader.openAsset(
                                assetPath: 'pdfs/software_portfolio.pdf',
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
