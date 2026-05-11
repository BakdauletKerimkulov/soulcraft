import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common_widgets/app_input_decoration.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../application/sign_in_controller.dart';
import 'widgets/sign_in_widgets.dart';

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
                  const SignInLogoBadge(),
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
                    SignInErrorBanner(text: errorText),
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
                  SignInSubmitButton(
                    loading: isLoading,
                    isRegister: _isRegister,
                    onPressed: _submitEmail,
                  ),
                  gapH16,
                  const SignInOrDivider(),
                  gapH16,
                  SignInGoogleButton(
                    loading: isLoading,
                    onPressed: () => ref
                        .read(signInControllerProvider.notifier)
                        .signInWithGoogle(),
                  ),
                  gapH24,
                  SignInToggleModeLink(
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
