import 'package:flutter/material.dart';
import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/widgets/text/background_section_text.dart';
import 'package:ramajana05/core/widgets/text/eyebrow_text.dart';
import 'package:ramajana05/features/contact/widget/contact_form_card.dart';
import 'package:ramajana05/features/contact/widget/contact_information.dart';

class ContactSection extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController messageController;
  final VoidCallback onSend;

  const ContactSection({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.messageController,
    required this.onSend,
  });

  static const double _mobileBreakpoint = 850;
  static const double _maxContentWidth = 1250;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < _mobileBreakpoint;

    final contactForm = ContactFormCard(
      nameController: nameController,
      emailController: emailController,
      messageController: messageController,
      onSend: onSend,
    );

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: size.height,
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          BackgroundSectionText(
            text: context.l10n.contact.toUpperCase(),
            isMobile: isMobile,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 24 : 80,
              vertical: isMobile ? 70 : 100,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: _maxContentWidth,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EyebrowText(
                      number: '04',
                      text: context.l10n.getInTouch.toUpperCase(),
                    ),
                    SizedBox(height: isMobile ? 45 : 65),
                    if (isMobile)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ContactInformation(isMobile: isMobile),
                          const SizedBox(height: 55),
                          contactForm,
                        ],
                      )
                    else
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ContactInformation(
                              isMobile: isMobile,
                            ),
                          ),
                          const SizedBox(width: 90),
                          Expanded(
                            child: contactForm,
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
