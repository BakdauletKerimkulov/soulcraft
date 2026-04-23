import 'package:flutter/material.dart';
import 'buttons.dart';
import '../constants/app_sizes.dart';
import '../constants/app_theme.dart';
import '../localization/string_hardcoded.dart';

Future<({String title, String category})?> showAddTaskDialog(
    BuildContext context) async {
  final r = await showAddDialog(context, title: 'Новое задание'.hardcoded, showTarget: false);
  if (r == null) return null;
  return (title: r.title, category: r.category);
}

Future<({String title, String category, int target})?> showAddHabitDialog(
    BuildContext context) async {
  final r = await showAddDialog(context, title: 'Новая привычка'.hardcoded, showTarget: true);
  if (r == null) return null;
  return (title: r.title, category: r.category, target: r.target ?? 21);
}

Future<({String title, String category, int? target})?> showAddDialog(
  BuildContext context, {
  required String title,
  required bool showTarget,
}) {
  final titleCtrl = TextEditingController();
  final targetCtrl = TextEditingController(text: '21');
  String category = 'Фокус'.hardcoded;
  return showDialog(
    context: context,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setSt) {
          return AlertDialog(
            backgroundColor: AppColors.card,
            title: Text(title, style: const TextStyle(color: Colors.white)),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: titleCtrl,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Название'.hardcoded,
                      labelStyle: const TextStyle(color: AppColors.purple300),
                    ),
                  ),
                  gapH12,
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    dropdownColor: AppColors.card,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Категория'.hardcoded,
                      labelStyle: const TextStyle(color: AppColors.purple300),
                    ),
                    items: [
                      'Фокус'.hardcoded,
                      'Коммуникация'.hardcoded,
                      'Креативность'.hardcoded,
                      'Физическая активность'.hardcoded,
                      'Семейные ценности'.hardcoded,
                    ]
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) => setSt(() => category = v ?? 'Фокус'.hardcoded),
                  ),
                  if (showTarget) ...[
                    gapH12,
                    TextField(
                      controller: targetCtrl,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Цель (дней)'.hardcoded,
                        labelStyle: const TextStyle(color: AppColors.purple300),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              AppTextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text('Отмена'.hardcoded),
              ),
              PrimaryButton(
                expand: false,
                color: AppColors.primary,
                onPressed: () {
                  if (titleCtrl.text.trim().isEmpty) return;
                  Navigator.pop(ctx, (
                    title: titleCtrl.text.trim(),
                    category: category,
                    target: int.tryParse(targetCtrl.text),
                  ));
                },
                child: Text('Создать'.hardcoded),
              ),
            ],
          );
        },
      );
    },
  );
}

void showSnack(BuildContext context, String text, {bool error = false}) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(text),
    backgroundColor: error ? Colors.red.shade700 : AppColors.primaryDark,
    behavior: SnackBarBehavior.floating,
    duration: const Duration(seconds: 2),
  ));
}

/// "Прервать задание?" dialog used by session screens.
///
/// Returns `true` if the user confirmed cancellation.
Future<bool> showCancelSessionDialog(
  BuildContext context, {
  required VoidCallback onConfirm,
}) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.card,
      title: Text(
        'Прервать задание?'.hardcoded,
        style: const TextStyle(color: Colors.white),
      ),
      content: Text(
        'Прогресс будет потерян.'.hardcoded,
        style: const TextStyle(color: AppColors.purple200),
      ),
      actions: [
        AppTextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text('Продолжить'.hardcoded),
        ),
        DestructiveButton(
          onPressed: () {
            Navigator.pop(ctx);
            onConfirm();
          },
          child: Text('Прервать'.hardcoded),
        ),
      ],
    ),
  );
  return r ?? false;
}

/// Styled warning snackbar with severity-based color.
void showWarningSnack(
  BuildContext context, {
  required String message,
  required int severity,
}) {
  final (bgColor, icon) = switch (severity) {
    1 => (AppColors.purple400, Icons.info_outline),
    2 => (AppColors.orange400, Icons.warning_amber),
    _ => (AppColors.red400, Icons.error_outline),
  };

  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            gapW8,
            Expanded(
              child: Text(
                message,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        backgroundColor: bgColor,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(Sizes.p16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Sizes.p12),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
}

Future<bool> showConfirmDialog(BuildContext context, String title, String message) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.card,
      title: Text(title, style: const TextStyle(color: Colors.white)),
      content: Text(message, style: const TextStyle(color: AppColors.purple100)),
      actions: [
        AppTextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text('Отмена'.hardcoded),
        ),
        PrimaryButton(
          expand: false,
          color: AppColors.primary,
          onPressed: () => Navigator.pop(ctx, true),
          child: Text('Да'.hardcoded),
        ),
      ],
    ),
  );
  return r ?? false;
}
