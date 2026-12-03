import 'package:flutter/material.dart';
import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';
import 'package:ramajana05/main.dart';

class LanguagePopupMenu extends StatefulWidget {
  const LanguagePopupMenu({
    super.key,
  });

  @override
  State<LanguagePopupMenu> createState() => _LanguagePopupMenuState();
}

class _LanguagePopupMenuState extends State<LanguagePopupMenu>
    with WidgetsBindingObserver {
  final MenuController _menuController = MenuController();

  Size? _lastSize;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final currentSize = MediaQuery.sizeOf(context);

    if (_lastSize != null && _lastSize != currentSize) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        if (_menuController.isOpen) {
          _menuController.close();
        }
      });
    }

    _lastSize = currentSize;
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final currentSize = MediaQuery.sizeOf(context);

      if (_lastSize != currentSize) {
        _lastSize = currentSize;

        if (_menuController.isOpen) {
          _menuController.close();
        }
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _toggleMenu() {
    if (_menuController.isOpen) {
      _menuController.close();
    } else {
      _menuController.open();
    }
  }

  void _changeLanguage(
    BuildContext context,
    String languageCode,
  ) {
    _menuController.close();

    MyApp.setLocale(
      context,
      Locale(languageCode),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    return MenuAnchor(
      controller: _menuController,
      alignmentOffset: const Offset(-120, 8),
      style: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(
          colors.surface,
        ),
        surfaceTintColor: const WidgetStatePropertyAll(
          Colors.transparent,
        ),
        elevation: const WidgetStatePropertyAll(0),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.all(8),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: colors.outlineVariant,
            ),
          ),
        ),
      ),
      menuChildren: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            16,
            8,
            16,
            8,
          ),
          child: SizedBox(
            width: 160,
            child: Text(
              'LANGUAGE',
              style: AppTextStyles.labelSmall(context),
            ),
          ),
        ),
        _LanguageMenuItem(
          code: 'DE',
          name: l10n.german,
          active: !isEnglish,
          onPressed: () => _changeLanguage(context, 'de'),
        ),
        _LanguageMenuItem(
          code: 'EN',
          name: 'English',
          active: isEnglish,
          onPressed: () => _changeLanguage(context, 'en'),
        ),
      ],
      builder: (context, controller, child) {
        return TextButton(
          onPressed: _toggleMenu,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
          ),
          child: Text(
            isEnglish ? 'EN' : 'DE',
            style: AppTextStyles.labelLarge(context),
          ),
        );
      },
    );
  }
}

class _LanguageMenuItem extends StatelessWidget {
  final String code;
  final String name;
  final bool active;
  final VoidCallback onPressed;

  const _LanguageMenuItem({
    required this.code,
    required this.name,
    required this.active,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      selected: active,
      child: MenuItemButton(
        onPressed: onPressed,
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.zero,
          ),
          overlayColor: WidgetStatePropertyAll(
            colors.primary.withValues(alpha: 0.05),
          ),
        ),
        child: Container(
          width: 176,
          constraints: const BoxConstraints(
            minHeight: 48,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: active
                ? colors.primary.withValues(alpha: 0.07)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 32,
                child: Text(
                  code,
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: active ? colors.primary : colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  name,
                  style: AppTextStyles.bodySmall(context).copyWith(
                    color: active ? colors.onSurface : colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 16,
                child: active
                    ? Icon(
                        Icons.check_rounded,
                        size: 16,
                        color: colors.primary,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
