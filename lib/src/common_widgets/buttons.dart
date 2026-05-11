import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../constants/app_theme.dart';
import 'tap_scale.dart';

/// Full-width filled button for primary actions ("Начать", "Выполнить").
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.color = AppColors.green500,
    this.expand = true,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final Color color;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final button = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          vertical: Sizes.p12,
          horizontal: Sizes.p20,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      ),
      child: child,
    );

    final result =
        expand ? SizedBox(width: double.infinity, child: button) : button;
    return onPressed != null ? TapScale(child: result) : result;
  }
}

/// Full-width outlined button for secondary actions ("Подтвердить", "+1").
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.icon,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final style = OutlinedButton.styleFrom(
      foregroundColor: Colors.white,
      side: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
      padding: const EdgeInsets.symmetric(vertical: Sizes.p12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
    );

    final button = SizedBox(
      width: double.infinity,
      child: icon != null
          ? OutlinedButton.icon(
              onPressed: onPressed,
              icon: Icon(icon, size: 18),
              label: child,
              style: style,
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: style,
              child: child,
            ),
    );
    return onPressed != null ? TapScale(child: button) : button;
  }
}

/// Red filled button for destructive dialog actions ("Прервать", "Удалить").
class DestructiveButton extends StatelessWidget {
  const DestructiveButton({
    super.key,
    required this.onPressed,
    required this.child,
  });

  final VoidCallback? onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red400,
        foregroundColor: Colors.white,
      ),
      child: child,
    );
  }
}

/// Subtle text button for cancel/skip actions in dialogs.
class AppTextButton extends StatelessWidget {
  const AppTextButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.color = AppColors.purple300,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(foregroundColor: color),
      child: child,
    );
  }
}
