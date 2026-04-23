import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../common_widgets/buttons.dart';
import '../../../../../common_widgets/gradient_button.dart';
import '../../../../../constants/app_sizes.dart';
import '../../../../../constants/app_theme.dart';
import '../../../../../localization/string_hardcoded.dart';
import '../../../domain/task.dart';
import '../domain/checkpoint_result.dart';
import 'checkpoint_shell.dart';

/// Photo checkpoint — user picks from camera or gallery, optional upload
/// to Firebase Storage before submitting.
class PhotoCheckpointView extends StatefulWidget {
  const PhotoCheckpointView({
    super.key,
    required this.checkpoint,
    required this.onSubmit,
    this.onPhotoUpload,
  });

  final SessionCheckpoint checkpoint;
  final void Function(String answer) onSubmit;
  final PhotoUploader? onPhotoUpload;

  @override
  State<PhotoCheckpointView> createState() => _PhotoCheckpointViewState();
}

class _PhotoCheckpointViewState extends State<PhotoCheckpointView> {
  final _picker = ImagePicker();
  File? _pickedPhoto;
  bool _uploading = false;

  bool get _canSubmit => !_uploading && _pickedPhoto != null;

  Future<void> _pick(ImageSource source) async {
    final xfile = await _picker.pickImage(
      source: source,
      maxWidth: 1200,
      imageQuality: 85,
    );
    if (xfile != null) {
      setState(() => _pickedPhoto = File(xfile.path));
    }
  }

  Future<void> _submit() async {
    final file = _pickedPhoto;
    if (file == null) return;

    String answer = file.path;

    if (widget.onPhotoUpload != null) {
      setState(() => _uploading = true);
      try {
        final uploaded = await widget.onPhotoUpload!(
          file,
          widget.checkpoint.id,
        );
        if (!mounted) return;
        if (uploaded != null) answer = uploaded;
      } catch (_) {
        // Fall through with local path — don't block the user on upload errors.
      }
      if (!mounted) return;
      setState(() => _uploading = false);
    }

    widget.onSubmit(answer);
  }

  @override
  Widget build(BuildContext context) {
    return CheckpointShell(
      icon: Icons.camera_alt,
      prompt: widget.checkpoint.prompt,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _PhotoFrame(
            file: _pickedPhoto,
            onTap: () => _pick(ImageSource.camera),
          ),
          gapH12,
          Row(
            children: [
              Expanded(
                child: SecondaryButton(
                  icon: Icons.camera_alt,
                  onPressed: () => _pick(ImageSource.camera),
                  child: Text('Камера'.hardcoded),
                ),
              ),
              gapW12,
              Expanded(
                child: SecondaryButton(
                  icon: Icons.photo_library,
                  onPressed: () => _pick(ImageSource.gallery),
                  child: Text('Галерея'.hardcoded),
                ),
              ),
            ],
          ),
          gapH16,
          GradientButton(
            onPressed: _canSubmit ? _submit : null,
            padding: const EdgeInsets.symmetric(vertical: Sizes.p12),
            child: _uploading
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

class _PhotoFrame extends StatelessWidget {
  const _PhotoFrame({required this.file, required this.onTap});

  final File? file;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        ),
        child: file != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(file!, fit: BoxFit.cover),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.add_a_photo,
                    color: AppColors.slate400,
                    size: 40,
                  ),
                  gapH8,
                  Text(
                    'Нажми, чтобы сфотографировать'.hardcoded,
                    style: const TextStyle(
                      color: AppColors.slate400,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
