import 'package:flutter_tts/flutter_tts.dart';

import 'posture_analyzer.dart';

/// Text-to-speech voice guidance with cooldown logic.
///
/// Speaks framing corrections and posture feedback in Russian,
/// respecting minimum gaps and repeat cooldowns to avoid
/// overwhelming the user.
class VoiceGuide {
  final FlutterTts _tts = FlutterTts();

  static const _minGap = Duration(seconds: 4);
  static const _repeatCooldown = Duration(seconds: 12);

  DateTime _lastSpokeAt = DateTime.fromMillisecondsSinceEpoch(0);
  String? _lastMessage;
  bool _isSpeaking = false;
  bool _disposed = false;

  Future<void> init() async {
    await _tts.setLanguage('ru-RU');
    await _tts.setSpeechRate(0.5);
    await _tts.setVolume(1.0);
    _tts.setStartHandler(() => _isSpeaking = true);
    _tts.setCompletionHandler(() {
      if (!_disposed) _isSpeaking = false;
    });
    _tts.setCancelHandler(() {
      if (!_disposed) _isSpeaking = false;
    });
    _tts.setErrorHandler((_) {
      if (!_disposed) _isSpeaking = false;
    });
  }

  Future<void> speakFraming(FramingIssue issue) {
    final message = switch (issue) {
      FramingIssue.noBody => 'Встаньте боком к камере',
      FramingIssue.raisePhone => 'Поднимите телефон выше',
      FramingIssue.lowerPhone => 'Опустите телефон ниже',
      FramingIssue.moveCloser => 'Поднесите телефон ближе',
      FramingIssue.turnSideways => 'Повернитесь боком к камере',
      FramingIssue.none => null,
    };
    if (message == null) return Future.value();
    return _speak(message);
  }

  Future<void> speakPosture(PostureResult result) => _speak(result.message);

  Future<void> _speak(String message) async {
    if (_disposed) return;

    final now = DateTime.now();
    final sinceLast = now.difference(_lastSpokeAt);

    // Stuck-speaking safeguard
    if (_isSpeaking && sinceLast < const Duration(seconds: 6)) return;

    if (sinceLast < _minGap) return;
    if (message == _lastMessage && sinceLast < _repeatCooldown) return;

    _lastMessage = message;
    _lastSpokeAt = now;
    _isSpeaking = true;
    try {
      await _tts.speak(message);
    } catch (_) {
      // ignore TTS errors
    } finally {
      _isSpeaking = false;
    }
  }

  Future<void> dispose() async {
    _disposed = true;
    await _tts.stop();
  }
}
