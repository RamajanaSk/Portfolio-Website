import 'package:flutter/material.dart';
import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/widgets/buttons/neon_outline_button.dart';
import 'package:ramajana05/features/contact/widget/contact_field.dart';

class ContactFormCard extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController messageController;
  final VoidCallback onSend;

  const ContactFormCard({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.messageController,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.sendMessage.toUpperCase(),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.asSoonAsICan,
            style: const TextStyle(
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 32),
          ContactField(
            controller: nameController,
            label: 'NAME',
            hint: l10n.yourName,
          ),
          const SizedBox(height: 20),
          ContactField(
            controller: emailController,
            label: 'EMAIL',
            hint: l10n.yourEmail,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 20),
          ContactField(
            controller: messageController,
            label: l10n.message.toUpperCase(),
            hint: l10n.yourMessage,
            maxLines: 5,
          ),
          const SizedBox(height: 30),
          Align(
            alignment: Alignment.centerRight,
            child: NeonOutlineButton(
              text: l10n.sendMessage,
              onPressed: onSend,
            ),
          ),
        ],
      ),
    );
  }
}
