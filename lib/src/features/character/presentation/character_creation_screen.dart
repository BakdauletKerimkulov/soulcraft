import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common_widgets/dialogs.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/gradient_button.dart';
import '../../../constants/app_sizes.dart';
import '../../../localization/string_hardcoded.dart';
import '../../personality_test/application/test_flow_notifier.dart';
import '../application/character_creation_controller.dart';
import '../domain/gender.dart';
import '../domain/hero_type.dart';
import '../domain/skin_tone.dart';
import 'widgets/creation_form_fields.dart';
import 'widgets/creation_hero_header.dart';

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
              CreationHeroHeader(
                hero: hero,
                personalityCode: pCode,
                gender: _gender,
                skinTone: _skinTone,
              ),
              const SizedBox(height: 22),
              CreationNameField(
                controller: _nameCtrl,
                formKey: _formKey,
                enabled: !submitState.isLoading,
              ),
              const SizedBox(height: 18),
              CreationGenderSelector(
                gender: _gender,
                onChanged: (g) => setState(() => _gender = g),
              ),
              const SizedBox(height: 18),
              CreationSkinToneSelector(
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
