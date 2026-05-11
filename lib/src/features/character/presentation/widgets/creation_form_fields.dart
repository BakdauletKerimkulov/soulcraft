import 'package:flutter/material.dart';

import '../../../../constants/app_sizes.dart';
import '../../../../constants/app_theme.dart';
import '../../../../localization/string_hardcoded.dart';
import '../../domain/gender.dart';
import '../../domain/skin_tone.dart';

// ── Name text field ──

class CreationNameField extends StatelessWidget {
  const CreationNameField({
    super.key,
    required this.controller,
    required this.formKey,
    required this.enabled,
  });

  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Имя героя'.hardcoded,
          style: const TextStyle(
            color: AppColors.purple300,
            fontWeight: FontWeight.w600,
          ),
        ),
        gapH8,
        Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            enabled: enabled,
            maxLength: 30,
            style: const TextStyle(color: Colors.white),
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return 'Введите имя героя'.hardcoded;
              }
              return null;
            },
            decoration: InputDecoration(
              hintText: 'Введите имя'.hardcoded,
              hintStyle: const TextStyle(color: AppColors.slate500),
              counterStyle: const TextStyle(color: AppColors.slate500),
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.05),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.primary.withValues(alpha: 0.3),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.purple400),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.red400),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.red400),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Gender selector ──

class CreationGenderSelector extends StatelessWidget {
  const CreationGenderSelector({
    super.key,
    required this.gender,
    required this.onChanged,
  });

  final Gender gender;
  final ValueChanged<Gender> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Пол'.hardcoded,
          style: const TextStyle(
            color: AppColors.purple300,
            fontWeight: FontWeight.w600,
          ),
        ),
        gapH8,
        Row(
          children: Gender.values
              .map(
                (g) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(Sizes.p4),
                    child: SelectableCard(
                      selected: gender == g,
                      label: g.label.hardcoded,
                      onTap: () => onChanged(g),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

// ── Skin tone selector ──

class CreationSkinToneSelector extends StatelessWidget {
  const CreationSkinToneSelector({
    super.key,
    required this.tone,
    required this.onChanged,
  });

  final SkinTone tone;
  final ValueChanged<SkinTone> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Тон кожи'.hardcoded,
          style: const TextStyle(
            color: AppColors.purple300,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: SkinTone.values.map((t) {
            final selected = tone == t;
            return Padding(
              padding: const EdgeInsets.only(right: Sizes.p12),
              child: GestureDetector(
                onTap: () => onChanged(t),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: selected ? 52 : 48,
                  height: selected ? 52 : 48,
                  decoration: BoxDecoration(
                    color: t.color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected
                          ? AppColors.purple400
                          : AppColors.primary.withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// ── Reusable selectable card ──

class SelectableCard extends StatelessWidget {
  const SelectableCard({
    super.key,
    required this.selected,
    required this.label,
    required this.onTap,
  });

  final bool selected;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(Sizes.p14),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary.withValues(alpha: 0.2)
              : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected
                ? AppColors.purple400
                : AppColors.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Center(
          child: Text(label, style: const TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
