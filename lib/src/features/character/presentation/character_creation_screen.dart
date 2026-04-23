import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common_widgets/character_avatar.dart';
import '../../../common_widgets/dialogs.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/gradient_button.dart';
import '../../../common_widgets/pill.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../personality_test/application/test_flow_notifier.dart';
import '../application/character_creation_controller.dart';
import '../domain/gender.dart';
import '../domain/hero_type.dart';
import '../domain/skin_tone.dart';

class CharacterCreationScreen extends ConsumerStatefulWidget {
  const CharacterCreationScreen({super.key});

  @override
  ConsumerState<CharacterCreationScreen> createState() =>
      _CharacterCreationScreenState();
}

class _CharacterCreationScreenState
    extends ConsumerState<CharacterCreationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  Gender _gender = Gender.male;
  SkinTone _skinTone = SkinTone.light;

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ok = await ref
        .read(characterCreationControllerProvider.notifier)
        .submit(name: _nameCtrl.text, gender: _gender, skinTone: _skinTone);
    if (!ok && mounted) {
      showSnack(context, 'Не удалось создать героя'.hardcoded);
    }
  }

  @override
  Widget build(BuildContext context) {
    final onboarding = ref.watch(testFlowProvider);
    final pCode = onboarding.personalityType?.code ?? 'INTJ';
    final hero = HeroType.fromPersonalityCode(pCode);
    final submitState = ref.watch(characterCreationControllerProvider);

    return Scaffold(
      body: GradientBackground(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              gapH16,
              _HeroHeader(
                hero: hero,
                personalityCode: pCode,
                gender: _gender,
                skinTone: _skinTone,
              ),
              const SizedBox(height: 22),
              _NameField(
                controller: _nameCtrl,
                formKey: _formKey,
                enabled: !submitState.isLoading,
              ),
              const SizedBox(height: 18),
              _GenderSelector(
                gender: _gender,
                onChanged: (g) => setState(() => _gender = g),
              ),
              const SizedBox(height: 18),
              _SkinToneSelector(
                tone: _skinTone,
                onChanged: (t) => setState(() => _skinTone = t),
              ),
              const SizedBox(height: 28),
              _SubmitButton(loading: submitState.isLoading, onPressed: _submit),
              gapH24,
            ],
          ),
        ),
      ),
    );
  }
}

// ── Header: pill + avatar + title + description ──

class _HeroHeader extends StatelessWidget {
  const _HeroHeader({
    required this.hero,
    required this.personalityCode,
    required this.gender,
    required this.skinTone,
  });

  final HeroType hero;
  final String personalityCode;
  final Gender gender;
  final SkinTone skinTone;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Pill(
            bg: AppColors.primary.withValues(alpha: 0.2),
            border: AppColors.purple400.withValues(alpha: 0.3),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.auto_awesome,
                  size: 18,
                  color: AppColors.purple300,
                ),
                const SizedBox(width: 6),
                Text(
                  'Ваш тип героя'.hardcoded,
                  style: const TextStyle(color: AppColors.purple200),
                ),
              ],
            ),
          ),
        ),
        gapH12,
        CharacterAvatar(
          personalityCode: personalityCode,
          gender: gender.name,
          skinTone: skinTone.name,
          size: 140,
        ),
        gapH12,
        Text(
          hero.title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        gapH4,
        Text(
          hero.description,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.purple200, fontSize: 14),
        ),
      ],
    );
  }
}

// ── Name text field ──

class _NameField extends StatelessWidget {
  const _NameField({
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

class _GenderSelector extends StatelessWidget {
  const _GenderSelector({required this.gender, required this.onChanged});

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
                    child: _SelectableCard(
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

class _SkinToneSelector extends StatelessWidget {
  const _SkinToneSelector({required this.tone, required this.onChanged});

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

class _SelectableCard extends StatelessWidget {
  const _SelectableCard({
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
        padding: const EdgeInsets.all(14),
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

// ── Submit button ──

class _SubmitButton extends StatelessWidget {
  const _SubmitButton({required this.loading, required this.onPressed});

  final bool loading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GradientButton(
      onPressed: loading ? null : onPressed,
      padding: const EdgeInsets.symmetric(vertical: Sizes.p20),
      child: loading
          ? const SizedBox(
              height: 22,
              width: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Text(
              'Создать героя'.hardcoded,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
  }
}
