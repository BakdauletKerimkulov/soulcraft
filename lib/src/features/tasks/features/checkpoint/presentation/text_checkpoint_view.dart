import 'package:flutter/material.dart';

import '../../../../../common_widgets/gradient_button.dart';
import '../../../../../constants/app_sizes.dart';
import '../../../../../constants/app_theme.dart';
import '../../../../../localization/string_hardcoded.dart';
import '../../../domain/task.dart';
import '../domain/checkpoint_result.dart';
import 'checkpoint_shell.dart';

/// Text / question checkpoint — textarea + AI validation + `askFollowUp`
/// two-phase flow with in-memory result cache.
class TextCheckpointView extends StatefulWidget {
  const TextCheckpointView({
    super.key,
    required this.checkpoint,
    required this.textController,
    required this.onSubmit,
    this.minTextLength = 0,
    this.onValidate,
  });

  final SessionCheckpoint checkpoint;
  final TextEditingController textController;
  final int minTextLength;
  final void Function(String answer) onSubmit;
  final TextValidator? onValidate;

  @override
  State<TextCheckpointView> createState() => _TextCheckpointViewState();
}

class _TextCheckpointViewState extends State<TextCheckpointView> {
  bool _validating = false;
  String? _feedback;

  /// Set when the validator returned a follow-up question. While non-null
  /// the text field captures the user's answer to that question and the
  /// original answer lives in [_originalAnswer].
  String? _followUpQuestion;
  String? _originalAnswer;

  bool get _inFollowUp => _followUpQuestion != null;

  /// In-memory cache of validation results for this screen instance —
  /// avoids re-calling the cloud function on identical retries.
  /// Key format: `checkpointId|previousAnswer|text`.
  final Map<String, TextValidationResult> _cache = {};

  String _cacheKey(String text, {String? previousAnswer}) =>
      '${widget.checkpoint.id}|${previousAnswer ?? ''}|$text';

  @override
  void initState() {
    super.initState();
    widget.textController.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.textController.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    if (_feedback != null) {
      setState(() => _feedback = null);
    } else {
      setState(() {});
    }
  }

  bool get _canSubmit {
    if (_validating) return false;
    // Follow-up answers don't enforce minTextLength (it applies to the
    // initial answer only).
    final required = _inFollowUp ? 1 : widget.minTextLength;
    return widget.textController.text.trim().length >= required;
  }

  Future<void> _submit() async {
    final currentText = widget.textController.text;

    if (widget.onValidate != null) {
      final key = _cacheKey(
        currentText,
        previousAnswer: _inFollowUp ? _originalAnswer : null,
      );

      // Layer 1 — in-memory cache.
      TextValidationResult? result = _cache[key];

      if (result == null) {
        setState(() {
          _validating = true;
          _feedback = null;
        });

        try {
          result = _inFollowUp
              ? await widget.onValidate!(
                  widget.checkpoint.id,
                  currentText,
                  previousQuestion: _followUpQuestion,
                  previousAnswer: _originalAnswer,
                )
              : await widget.onValidate!(widget.checkpoint.id, currentText);
          if (result != null) _cache[key] = result;
        } catch (_) {
          // On error, accept — don't block the user.
        }

        if (!mounted) return;
        setState(() => _validating = false);
      }

      if (result != null &&
          result.requiresFollowUp &&
          result.followUpQuestion != null) {
        setState(() {
          _originalAnswer = currentText;
          _followUpQuestion = result!.followUpQuestion;
          widget.textController.clear();
        });
        return;
      }

      if (result != null && !result.valid) {
        setState(() => _feedback = result!.feedback);
        return;
      }
    }

    final finalAnswer = _inFollowUp
        ? '${_originalAnswer!}\n\n→ $_followUpQuestion\n$currentText'
        : currentText;
    widget.onSubmit(finalAnswer);
  }

  @override
  Widget build(BuildContext context) {
    return CheckpointShell(
      icon: _inFollowUp ? Icons.help_outline : Icons.edit_note,
      iconColor: _inFollowUp ? AppColors.amber400 : AppColors.primary,
      prompt: _inFollowUp ? _followUpQuestion! : widget.checkpoint.prompt,
      followUpQuote: _inFollowUp ? _originalAnswer : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _InputField(
            controller: widget.textController,
            enabled: !_validating,
            hasError: _feedback != null,
          ),
          if (_feedback != null) ...[
            gapH8,
            _FeedbackBox(text: _feedback!),
          ] else if (widget.minTextLength > 0 && !_inFollowUp) ...[
            gapH8,
            _CharCounter(
              length: widget.textController.text.trim().length,
              required: widget.minTextLength,
              met: _canSubmit,
            ),
          ],
          gapH16,
          GradientButton(
            onPressed: _canSubmit ? _submit : null,
            padding: const EdgeInsets.symmetric(vertical: Sizes.p12),
            child: _validating
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(
                    'Отправить'.hardcoded,
                    style: const TextStyle(color: Colors.white),
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ──

class _InputField extends StatelessWidget {
  const _InputField({
    required this.controller,
    required this.enabled,
    required this.hasError,
  });

  final TextEditingController controller;
  final bool enabled;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      enabled: enabled,
      maxLines: 5,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Напиши здесь...'.hardcoded,
        hintStyle: const TextStyle(color: AppColors.slate500),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.05),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Sizes.p12),
          borderSide: BorderSide(
            color: hasError
                ? AppColors.red400.withValues(alpha: 0.5)
                : AppColors.primary.withValues(alpha: 0.3),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Sizes.p12),
          borderSide: const BorderSide(color: AppColors.purple400),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Sizes.p12),
          borderSide: BorderSide(
            color: AppColors.primary.withValues(alpha: 0.2),
          ),
        ),
      ),
    );
  }
}

class _FeedbackBox extends StatelessWidget {
  const _FeedbackBox({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(Sizes.p12),
      decoration: BoxDecoration(
        color: AppColors.red400.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(Sizes.p8),
        border: Border.all(color: AppColors.red400.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: AppColors.red400, size: 16),
          gapW8,
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: AppColors.red400, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _CharCounter extends StatelessWidget {
  const _CharCounter({
    required this.length,
    required this.required,
    required this.met,
  });

  final int length;
  final int required;
  final bool met;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        '$length / $required',
        style: TextStyle(
          color: met ? AppColors.green300 : AppColors.purple300,
          fontSize: 12,
        ),
      ),
    );
  }
}
