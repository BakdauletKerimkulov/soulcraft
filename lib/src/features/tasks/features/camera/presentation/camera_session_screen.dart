import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../common_widgets/dialogs.dart';
import '../../../../../constants/app_sizes.dart';
import '../../../../../constants/app_theme.dart';
import '../application/camera_session_config.dart';
import '../application/camera_session_controller.dart';
import '../application/camera_session_state.dart';
import 'widgets/camera_session_panels.dart';

class CameraSessionArgs {
  const CameraSessionArgs({
    required this.taskTitle,
    this.holdSeconds = 10,
  });
  final String taskTitle;
  final int holdSeconds;
}

class CameraSessionScreen extends ConsumerStatefulWidget {
  const CameraSessionScreen({
    super.key,
    required this.taskTitle,
    this.holdSeconds = 10,
  });

  final String taskTitle;
  final int holdSeconds;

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
    ));
    final outcome = await ctrl.done;
    if (!mounted || _finishing) return;
    _finishing = true;

    if (outcome == CameraSessionOutcome.success) {
      await Future.delayed(const Duration(seconds: 2));
    }
    if (!mounted) return;
    // Return camera confidence (1.0 for success) or null for cancel/fail.
    Navigator.of(context).pop(
      outcome == CameraSessionOutcome.success ? 1.0 : null,
    );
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
    final status = ref.read(cameraSessionControllerProvider).status;
    if (status == CameraSessionStatus.success) return;
    showCancelSessionDialog(
      context,
      onConfirm: () {
        _finishing = true;
        ref.read(cameraSessionControllerProvider.notifier).cancel();
        if (mounted) Navigator.of(context).pop(false);
      },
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
              CameraSessionPreview(camera: camera)
            else
              const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            CameraTopBar(title: widget.taskTitle, onCancel: _confirmCancel),
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + Sizes.p16,
              left: Sizes.p16,
              right: Sizes.p16,
              child: CameraBottomPanel(
                status: state.status,
                postureResult: state.postureResult,
                framingIssue: state.framingIssue,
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

