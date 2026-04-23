import 'package:just_audio/just_audio.dart';

/// Manages ambient audio playback during task sessions.
///
/// Wraps [AudioPlayer] with session lifecycle:
/// start → pause (on background) → resume (on foreground) → stop.
class SessionAudioPlayer {
  SessionAudioPlayer();

  AudioPlayer? _player;
  String? _currentAsset;

  bool get isPlaying => _player?.playing ?? false;

  /// Start playing the given asset in a loop.
  Future<void> start(String assetPath) async {
    _currentAsset = assetPath;
    _player = AudioPlayer();
    await _player!.setAsset(assetPath);
    await _player!.setLoopMode(LoopMode.all);
    await _player!.setVolume(0.6);
    await _player!.play();
  }

  /// Pause playback (e.g. app went to background).
  Future<void> pause() async {
    await _player?.pause();
  }

  /// Resume playback (e.g. app returned to foreground).
  Future<void> resume() async {
    if (_currentAsset != null) {
      await _player?.play();
    }
  }

  /// Stop and release resources.
  Future<void> dispose() async {
    await _player?.stop();
    await _player?.dispose();
    _player = null;
    _currentAsset = null;
  }
}
