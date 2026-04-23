import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../common_widgets/dialogs.dart';
import '../../../../../common_widgets/gradient_background.dart';
import '../../../../../constants/app_sizes.dart';
import '../application/session_audio_player.dart';
import '../../checkpoint/application/session_verification_controller.dart';
import '../application/task_session_service.dart';
import '../../../domain/task.dart';
import '../domain/task_session.dart';
import '../../checkpoint/presentation/session_checkpoint_view.dart';
import 'session_header.dart';
import 'session_result_view.dart';
import 'session_timer_view.dart';

class TaskSessionScreen extends ConsumerStatefulWidget {
  final Task task;
  const TaskSessionScreen({super.key, required this.task});

  @override
  ConsumerState<TaskSessionScreen> createState() => _TaskSessionScreenState();
}

class _TaskSessionScreenState extends ConsumerState<TaskSessionScreen>
    with WidgetsBindingObserver {
  final TextEditingController _textCtrl = TextEditingController();
  SessionAudioPlayer? _audioPlayer;
  bool _finishing = false;
  bool _inBackground = false;

  bool get _hasAudio =>
      widget.task.verification is PassiveVerification &&
      (widget.task.verification as PassiveVerification).hasAudio;

  bool get _hasAiValidation {
    final v = widget.task.verification;
    return (v is InteractionVerification && v.aiConfig != null) ||
        (v is HybridVerification && v.aiConfig != null);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (_hasAudio) {
      _audioPlayer = SessionAudioPlayer()
        ..start('assets/audio/good_b_music-ambiant-relax-sounds-10621.mp3');
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _awaitOutcome();
      // Single subscription — not inside build() to avoid duplicate snackbars.
      ref.listenManual(
        taskSessionNotifierProvider.select((s) => s.warning),
        (prev, next) {
          if (next != null && next != prev) {
            showWarningSnack(
              context,
              message: next,
              severity: ref.read(
                taskSessionNotifierProvider
                    .select((s) => s.backgroundExitCount),
              ),
            );
          }
        },
      );
    });
  }

  Future<void> _awaitOutcome() async {
    final ctrl = ref.read(taskSessionNotifierProvider.notifier);
    await ctrl.start(widget.task);
    final result = await ctrl.done;
    if (!mounted || _finishing) return;
    _finishing = true;
    _audioPlayer?.dispose();
    _audioPlayer = null;
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    Navigator.of(context).pop(result);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycle) {
    final ctrl = ref.read(taskSessionNotifierProvider.notifier);
    if (lifecycle == AppLifecycleState.paused && !_inBackground) {
      _inBackground = true;
      _audioPlayer?.pause();
      ctrl.onBackground();
    } else if (lifecycle == AppLifecycleState.resumed && _inBackground) {
      _inBackground = false;
      _audioPlayer?.resume();
      ctrl.onForeground();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _audioPlayer?.dispose();
    _textCtrl.dispose();
    super.dispose();
  }

  void _onCancel() {
    if (_finishing) return;
    showCancelSessionDialog(
      context,
      onConfirm: () =>
          ref.read(taskSessionNotifierProvider.notifier).cancel(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sessionState = ref.watch(taskSessionNotifierProvider);
    final verification =
        ref.watch(sessionVerificationControllerProvider.notifier);
    final ctrl = ref.read(taskSessionNotifierProvider.notifier);

    final terminal = sessionState.status == SessionStatus.completed ||
        sessionState.status == SessionStatus.failed ||
        sessionState.status == SessionStatus.cancelled;

    return PopScope(
      canPop: terminal,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _onCancel();
      },
      child: Scaffold(
        body: GradientBackground(
          child: Column(
            children: [
              SessionHeader(
                title: widget.task.title,
                icon: widget.task.icon,
                onCancel: _onCancel,
                audioPlayer: _audioPlayer,
              ),
              gapH24,
              Expanded(
                child: switch (sessionState.status) {
                  SessionStatus.idle =>
                    const Center(child: CircularProgressIndicator()),
                  SessionStatus.running || SessionStatus.paused =>
                    SessionTimerView(
                      progress: sessionState.progress,
                      secondsRemaining: sessionState.secondsRemaining,
                      isPaused:
                          sessionState.status == SessionStatus.paused,
                      verification: widget.task.verification,
                    ),
                  SessionStatus.checkpoint =>
                    sessionState.activeCheckpoint == null
                        ? const Center(child: CircularProgressIndicator())
                        : _SessionCheckpoint(
                            task: widget.task,
                            checkpoint: sessionState.activeCheckpoint!,
                            textController: _textCtrl,
                            hasAiValidation: _hasAiValidation,
                            verification: verification,
                            sessionId:
                                ctrl.evidence?.sessionId ?? '',
                            onSubmit: (answer) {
                              ctrl.submitCheckpoint(
                                sessionState.activeCheckpoint!.id,
                                answer: answer,
                              );
                              _textCtrl.clear();
                            },
                          ),
                  SessionStatus.completed =>
                    SessionCompletedView(task: widget.task),
                  SessionStatus.failed => const SessionFailedView(),
                  SessionStatus.cancelled => const SizedBox.shrink(),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SessionCheckpoint extends StatelessWidget {
  const _SessionCheckpoint({
    required this.task,
    required this.checkpoint,
    required this.textController,
    required this.hasAiValidation,
    required this.verification,
    required this.sessionId,
    required this.onSubmit,
  });

  final Task task;
  final SessionCheckpoint checkpoint;
  final TextEditingController textController;
  final bool hasAiValidation;
  final SessionVerificationController verification;
  final String sessionId;
  final void Function(String answer) onSubmit;

  @override
  Widget build(BuildContext context) {
    final v = task.verification;
    final minLen = switch (v) {
      InteractionVerification(:final aiConfig) => aiConfig?.minTextLength ?? 0,
      HybridVerification(:final aiConfig) => aiConfig?.minTextLength ?? 0,
      _ => 0,
    };
    return SessionCheckpointView(
      checkpoint: checkpoint,
      textController: textController,
      minTextLength: minLen,
      onValidate: hasAiValidation
          ? (checkpointId, text,
                  {String? previousQuestion, String? previousAnswer}) =>
              verification.validateText(
                taskId: task.id,
                checkpointId: checkpointId,
                text: text,
                previousQuestion: previousQuestion,
                previousAnswer: previousAnswer,
              )
          : null,
      onPhotoUpload: (photo, checkpointId) => verification.uploadPhoto(
        photo: photo,
        sessionId: sessionId,
        checkpointId: checkpointId,
      ),
      onSubmit: onSubmit,
    );
  }
}
