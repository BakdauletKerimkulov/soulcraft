import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../constants/app_theme.dart';

/// Standard [InputDecoration] for text fields across the app — consistent
/// colors, borders, and error states. Eliminates ~60 lines of boilerplate
/// per usage site.
InputDecoration appInputDecoration({
  String? labelText,
  String? hintText,
  Widget? prefixIcon,
  Widget? suffixIcon,
  String? counterText,
}) {
  final enabled = OutlineInputBorder(
    borderRadius: BorderRadius.circular(Sizes.p12),
    borderSide: BorderSide(color: AppColors.primary.withValues(alpha: 0.3)),
  );
  final focused = OutlineInputBorder(
    borderRadius: BorderRadius.circular(Sizes.p12),
    borderSide: const BorderSide(color: AppColors.purple400),
  );
  final error = OutlineInputBorder(
    borderRadius: BorderRadius.circular(Sizes.p12),
    borderSide: const BorderSide(color: AppColors.red400),
  );

  return InputDecoration(
    labelText: labelText,
    labelStyle: const TextStyle(color: AppColors.purple300),
    hintText: hintText,
    hintStyle: const TextStyle(color: AppColors.slate500),
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    counterText: counterText,
    counterStyle: const TextStyle(color: AppColors.slate500),
    filled: true,
    fillColor: Colors.white.withValues(alpha: 0.05),
    enabledBorder: enabled,
    focusedBorder: focused,
    errorBorder: error,
    focusedErrorBorder: error,
    disabledBorder: enabled,
  );
}
