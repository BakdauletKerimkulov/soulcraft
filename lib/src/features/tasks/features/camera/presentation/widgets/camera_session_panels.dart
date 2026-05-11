import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import '../../../../../../common_widgets/buttons.dart';
import '../../../../../../constants/app_sizes.dart';
import '../../../../../../constants/app_theme.dart';
import '../../../../../../localization/string_hardcoded.dart';
import '../../application/camera_session_state.dart';
import '../../domain/posture_analyzer.dart';

class CameraSessionPreview extends StatelessWidget {
  const CameraSessionPreview({super.key, required this.camera});
  final CameraController camera;

  @override
  Widget build(BuildContext context) {
    final preview = camera.value.previewSize;
    if (preview == null) return const SizedBox.shrink();
    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: preview.height,
          height: preview.width,
          child: camera.buildPreview(),
        ),
      ),
    );
  }
}

class CameraTopBar extends StatelessWidget {
  const CameraTopBar({super.key, required this.title, required this.onCancel});
  final String title;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + Sizes.p8,
      left: Sizes.p16,
      right: Sizes.p16,
      child: Row(
        children: [
          IconButton(
            onPressed: onCancel,
            icon: const Icon(Icons.close, color: Colors.white),
            style: IconButton.styleFrom(
              backgroundColor: Colors.black54,
              shape: const CircleBorder(),
            ),
          ),
          gapW12,
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CameraBottomPanel extends StatelessWidget {
  const CameraBottomPanel({
    super.key,
    required this.status,
    required this.postureResult,
    required this.framingIssue,
    required this.holdSeconds,
    required this.holdTarget,
    required this.onRetry,
  });

  final CameraSessionStatus status;
  final PostureResult? postureResult;
  final FramingIssue framingIssue;
  final int holdSeconds;
  final int holdTarget;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    // Determine feedback text: framing issue > posture message > status text.
    final framingText = framingIssue.feedbackText;
    final feedbackText = framingText ??
        postureResult?.message ??
        status.feedbackText;

    final feedbackColor = postureResult != null && framingIssue == FramingIssue.none
        ? postureResult!.status.color
        : status.feedbackColor;

    return Container(
      padding: const EdgeInsets.all(Sizes.p16),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(Sizes.p16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Posture angle indicator
          if (postureResult != null && framingIssue == FramingIssue.none) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  postureResult!.status.icon,
                  color: postureResult!.status.color,
                  size: 20,
                ),
                gapW8,
                Text(
                  'Угол: ${postureResult!.angle.round()}°'.hardcoded,
                  style: TextStyle(
                    color: postureResult!.status.color,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            gapH8,
          ],
          Text(
            feedbackText,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: feedbackColor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (status == CameraSessionStatus.holding) ...[
            gapH8,
            Text(
              '$holdSeconds / $holdTarget сек'.hardcoded,
              style: const TextStyle(
                color: AppColors.green500,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
          if (status == CameraSessionStatus.success) ...[
            gapH8,
            const Icon(Icons.check_circle, color: AppColors.green500, size: 48),
          ],
          if (status == CameraSessionStatus.retry) ...[
            gapH12,
            PrimaryButton(
              expand: false,
              onPressed: onRetry,
              color: AppColors.primary,
              child: Text('Попробовать снова'.hardcoded),
            ),
          ],
          if (status == CameraSessionStatus.permissionDenied) ...[
            gapH12,
            PrimaryButton(
              expand: false,
              onPressed: () {},
              color: AppColors.primary,
              child: Text('Открыть настройки'.hardcoded),
            ),
          ],
        ],
      ),
    );
  }
}
