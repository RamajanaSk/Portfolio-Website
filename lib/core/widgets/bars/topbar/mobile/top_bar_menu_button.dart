import 'package:flutter/material.dart';

class TopBarMenuButton extends StatelessWidget {
  final VoidCallback onPressed;

  const TopBarMenuButton({
    super.key,
    required this.onPressed,
  });

  static const double _size = 44;
  static const double _borderRadius = 10;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Tooltip(
      message: MaterialLocalizations.of(context).openAppDrawerTooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(
            _borderRadius,
          ),
          child: Container(
            width: _size,
            height: _size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                _borderRadius,
              ),
              border: Border.all(
                color: colorScheme.onSurface.withValues(
                  alpha: .10,
                ),
              ),
            ),
            child: Icon(
              Icons.menu_rounded,
              size: 23,
              color: colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
