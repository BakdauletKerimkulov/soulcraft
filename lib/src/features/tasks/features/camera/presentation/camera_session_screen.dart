import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../common_widgets/buttons.dart';
import '../../../../../common_widgets/dialogs.dart';
import '../../../../../constants/app_sizes.dart';
import '../../../../../constants/app_theme.dart';
import '../../../../../localization/string_hardcoded.dart';
import '../application/camera_session_controller.dart';
import '../application/camera_session_state.dart';
import '../domain/posture_score.dart';

class CameraSessionArgs {
  const CameraSessionArgs({
    required this.taskTitle,
    this.holdSeconds = 5,
    this.threshold = 0.6,
  });
  final String taskTitle;
  final int holdSeconds;
  final double threshold;
}

class CameraSessionScreen extends ConsumerStatefulWidget {
  const CameraSessionScreen({
    super.key,
    required this.taskTitle,
    this.holdSeconds = 5,
    this.threshold = 0.6,
  });

  final String taskTitle;
  final int holdSeconds;
  final double threshold;

  @override
  ConsumerState<CameraSessionScreen> createState() =>
      _CameraSessionScreenState();
}

class _CameraSessionScreenState extends ConsumerState<CameraSessionScreen>
    with WidgetsBindingObserver {
  bool _finishing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    WidgetsBinding.instance.addPostFrameCallback((_) => _startSession());
  }

  Future<void> _startSession() async {
    final ctrl = ref.read(cameraSessionControllerProvider.notifier);
    await ctrl.start(CameraSessionConfig(
      holdDurationSeconds: widget.holdSeconds,
      scoreThreshold: widget.threshold,
    ));
    final outcome = await ctrl.done;
    if (!mounted || _finishing) return;
    _finishing = true;

    if (outcome == CameraSessionOutcome.success) {
      await Future.delayed(const Duration(seconds: 2));
    }
    if (!mounted) return;
    Navigator.of(context).pop(outcome == CameraSessionOutcome.success);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycle) {
    final ctrl = ref.read(cameraSessionControllerProvider.notifier);
    switch (lifecycle) {
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        ctrl.pause();
      case AppLifecycleState.resumed:
        ctrl.resume();
      case AppLifecycleState.detached:
        break;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    super.dispose();
  }

  void _confirmCancel() {
    if (_finishing) return;
    showCancelSessionDialog(
      context,
      onConfirm: () =>
          ref.read(cameraSessionControllerProvider.notifier).cancel(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(cameraSessionControllerProvider);
    final camera = ref.read(cameraSessionControllerProvider.notifier).camera;

    final terminal = state.status == CameraSessionStatus.success ||
        state.status == CameraSessionStatus.failed ||
        state.status == CameraSessionStatus.permissionDenied;

    return PopScope(
      canPop: terminal,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _confirmCancel();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          fit: StackFit.expand,
          children: [
            if (camera != null && camera.value.isInitialized)
              _CameraPreview(camera: camera)
            else
              const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            _TopBar(title: widget.taskTitle, onCancel: _confirmCancel),
            if (state.status == CameraSessionStatus.detecting ||
                state.status == CameraSessionStatus.holding)
              _PoseGuide(
                isHolding: state.status == CameraSessionStatus.holding,
              ),
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + Sizes.p16,
              left: Sizes.p16,
              right: Sizes.p16,
              child: _BottomPanel(
                status: state.status,
                analysis: state.lastAnalysis,
                smoothedScore: state.smoothedScore,
                holdSeconds: state.holdSeconds,
                holdTarget: widget.holdSeconds,
                onRetry: () => ref
                    .read(cameraSessionControllerProvider.notifier)
                    .retry(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CameraPreview extends StatelessWidget {
  const _CameraPreview({required this.camera});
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
          child: Transform.scale(
            scaleX: -1,
            child: CameraPreview(camera),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.title, required this.onCancel});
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

class _PoseGuide extends StatelessWidget {
  const _PoseGuide({required this.isHolding});
  final bool isHolding;

  @override
  Widget build(BuildContext context) {
    final color = isHolding ? AppColors.green500 : Colors.white54;
    return Center(
      child: Container(
        width: 200,
        height: 280,
        decoration: BoxDecoration(
          border: Border.all(color: color, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          Icons.person_outline,
          size: 80,
          color: isHolding ? AppColors.green500 : Colors.white38,
        ),
      ),
    );
  }
}

class _BottomPanel extends StatelessWidget {
  const _BottomPanel({
    required this.status,
    required this.analysis,
    required this.smoothedScore,
    required this.holdSeconds,
    required this.holdTarget,
    required this.onRetry,
  });

  final CameraSessionStatus status;
  final PostureAnalysis analysis;
  final double smoothedScore;
  final int holdSeconds;
  final int holdTarget;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final feedbackText =
        status == CameraSessionStatus.detecting && analysis.personDetected
            ? analysis.feedback
            : status.feedbackText;

    return Container(
      padding: const EdgeInsets.all(Sizes.p16),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(Sizes.p16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (analysis.personDetected) ...[
            Row(
              children: [
                Text(
                  'Осанка'.hardcoded,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                gapW8,
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: smoothedScore),
                      duration: const Duration(milliseconds: 300),
                      builder: (_, v, __) => LinearProgressIndicator(
                        value: v,
                        minHeight: 8,
                        backgroundColor: Colors.white24,
                        valueColor: AlwaysStoppedAnimation(
                          smoothedScore >= 0.6
                              ? AppColors.green500
                              : AppColors.orange400,
                        ),
                      ),
                    ),
                  ),
                ),
                gapW8,
                Text(
                  '${(smoothedScore * 100).round()}%',
                  style: TextStyle(
                    color: smoothedScore >= 0.6
                        ? AppColors.green500
                        : AppColors.orange400,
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
              color: status.feedbackColor,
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
