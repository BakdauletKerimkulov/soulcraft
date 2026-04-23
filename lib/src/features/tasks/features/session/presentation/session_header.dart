import 'package:flutter/material.dart';
import '../../../../../constants/app_sizes.dart';
import '../application/session_audio_player.dart';

class SessionHeader extends StatefulWidget {
  final String title;
  final String? icon;
  final VoidCallback onCancel;
  final SessionAudioPlayer? audioPlayer;
  const SessionHeader({
    super.key,
    required this.title,
    this.icon,
    required this.onCancel,
    this.audioPlayer,
  });

  @override
  State<SessionHeader> createState() => _SessionHeaderState();
}

class _SessionHeaderState extends State<SessionHeader> {
  bool _muted = false;

  void _toggleMute() {
    setState(() => _muted = !_muted);
    if (_muted) {
      widget.audioPlayer?.pause();
    } else {
      widget.audioPlayer?.resume();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: widget.onCancel,
          icon: const Icon(Icons.close, color: Colors.white),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white.withValues(alpha: 0.1),
            shape: const CircleBorder(),
          ),
        ),
        gapW12,
        if (widget.icon != null) ...[
          Text(widget.icon!, style: const TextStyle(fontSize: 24)),
          gapW8,
        ],
        Expanded(
          child: Text(widget.title,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
        ),
        if (widget.audioPlayer != null)
          IconButton(
            onPressed: _toggleMute,
            icon: Icon(
              _muted ? Icons.volume_off : Icons.volume_up,
              color: Colors.white,
            ),
            style: IconButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              shape: const CircleBorder(),
            ),
          ),
      ],
    );
  }
}
