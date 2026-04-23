import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common_widgets/app_input_decoration.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/gradient_button.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../application/sign_in_controller.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _isRegister = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitEmail() async {
    if (!_formKey.currentState!.validate()) return;
    final ctrl = ref.read(signInControllerProvider.notifier);
    if (_isRegister) {
      await ctrl.signUp(
        email: _emailCtrl.text,
        password: _passwordCtrl.text,
      );
    } else {
      await ctrl.signIn(
        email: _emailCtrl.text,
        password: _passwordCtrl.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(signInControllerProvider);
    final isLoading = state.isLoading;
    final errorText = state.hasError
        ? SignInController.humaniseError(state.error!).hardcoded
        : null;
    return Scaffold(
      body: GradientBackground(
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _LogoBadge(),
                  gapH24,
                  Text(
                    _isRegister
                        ? 'Создать аккаунт'.hardcoded
                        : 'Войти'.hardcoded,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  gapH24,
                  if (errorText != null) ...[
                    _ErrorBanner(text: errorText),
                    gapH16,
                  ],
                  TextFormField(
                    controller: _emailCtrl,
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.emailAddress,
                    autocorrect: false,
                    enabled: !isLoading,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Введите email'.hardcoded;
                      }
                      if (!v.contains('@')) return 'Некорректный email'.hardcoded;
                      return null;
                    },
                    decoration: appInputDecoration(
                      labelText: 'Email'.hardcoded,
                      prefixIcon: const Icon(
                        Icons.email_outlined,
                        color: AppColors.purple400,
                      ),
                    ),
                  ),
                  gapH12,
                  TextFormField(
                    controller: _passwordCtrl,
                    style: const TextStyle(color: Colors.white),
                    obscureText: true,
                    enabled: !isLoading,
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return 'Введите пароль'.hardcoded;
                      }
                      if (_isRegister && v.length < 6) {
                        return 'Минимум 6 символов'.hardcoded;
                      }
                      return null;
                    },
                    decoration: appInputDecoration(
                      labelText: _isRegister
                          ? 'Пароль (6+ символов)'.hardcoded
                          : 'Пароль'.hardcoded,
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        color: AppColors.purple400,
                      ),
                    ),
                  ),
                  gapH16,
                  _SubmitButton(
                    loading: isLoading,
                    isRegister: _isRegister,
                    onPressed: _submitEmail,
                  ),
                  gapH16,
                  const _OrDivider(),
                  gapH16,
                  _GoogleButton(
                    loading: isLoading,
                    onPressed: () => ref
                        .read(signInControllerProvider.notifier)
                        .signInWithGoogle(),
                  ),
                  gapH24,
                  _ToggleModeLink(
                    isRegister: _isRegister,
                    onTap: () => setState(() {
                      _isRegister = !_isRegister;
                      // Clear any leftover error when switching modes.
                      ref.invalidate(signInControllerProvider);
                    }),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Sections ──

class _LogoBadge extends StatelessWidget {
  const _LogoBadge();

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

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.text});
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

class _SubmitButton extends StatelessWidget {
  const _SubmitButton({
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

class _OrDivider extends StatelessWidget {
  const _OrDivider();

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

class _GoogleButton extends StatelessWidget {
  const _GoogleButton({required this.loading, required this.onPressed});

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

class _ToggleModeLink extends StatelessWidget {
  const _ToggleModeLink({required this.isRegister, required this.onTap});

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
