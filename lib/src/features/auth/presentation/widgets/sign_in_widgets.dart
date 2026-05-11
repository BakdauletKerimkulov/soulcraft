import 'package:flutter/material.dart';

import '../../../../common_widgets/gradient_button.dart';
import '../../../../constants/app_sizes.dart';
import '../../../../constants/app_theme.dart';
import '../../../../localization/string_hardcoded.dart';

class SignInLogoBadge extends StatelessWidget {
  const SignInLogoBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.indigoDark],
          ),
          borderRadius: BorderRadius.circular(Sizes.p20),
        ),
        child: const Icon(Icons.shield_moon, size: 40, color: Colors.white),
      ),
    );
  }
}

class SignInErrorBanner extends StatelessWidget {
  const SignInErrorBanner({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Sizes.p12),
      decoration: BoxDecoration(
        color: AppColors.red400.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(Sizes.p12),
      ),
      child: Text(
        text,
        style: const TextStyle(color: AppColors.red400),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class SignInSubmitButton extends StatelessWidget {
  const SignInSubmitButton({
    super.key,
    required this.loading,
    required this.isRegister,
    required this.onPressed,
  });

  final bool loading;
  final bool isRegister;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GradientButton(
      onPressed: loading ? null : onPressed,
      padding: const EdgeInsets.symmetric(vertical: Sizes.p16),
      child: loading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Text(
              isRegister
                  ? 'Зарегистрироваться'.hardcoded
                  : 'Войти'.hardcoded,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
    );
  }
}

class SignInOrDivider extends StatelessWidget {
  const SignInOrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(color: AppColors.purple400.withValues(alpha: 0.3)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
          child: Text(
            'или'.hardcoded,
            style: const TextStyle(color: AppColors.purple300),
          ),
        ),
        Expanded(
          child: Divider(color: AppColors.purple400.withValues(alpha: 0.3)),
        ),
      ],
    );
  }
}

class SignInGoogleButton extends StatelessWidget {
  const SignInGoogleButton({
    super.key,
    required this.loading,
    required this.onPressed,
  });

  final bool loading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: loading ? null : onPressed,
      icon: const Text(
        'G',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          color: Colors.white,
        ),
      ),
      label: Text(
        'Войти через Google'.hardcoded,
        style: const TextStyle(color: Colors.white),
      ),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Colors.white.withValues(alpha: 0.3)),
        padding: const EdgeInsets.symmetric(vertical: Sizes.p12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Sizes.p12),
        ),
      ),
    );
  }
}

class SignInToggleModeLink extends StatelessWidget {
  const SignInToggleModeLink({
    super.key,
    required this.isRegister,
    required this.onTap,
  });

  final bool isRegister;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        isRegister
            ? 'Уже есть аккаунт? Войти'.hardcoded
            : 'Нет аккаунта? Зарегистрироваться'.hardcoded,
        textAlign: TextAlign.center,
        style: const TextStyle(color: AppColors.purple400),
      ),
    );
  }
}
