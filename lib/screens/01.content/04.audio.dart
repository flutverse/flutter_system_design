import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WorkableAudioPlayerWidget extends StatefulWidget {
  const WorkableAudioPlayerWidget({super.key});

  @override
  State<WorkableAudioPlayerWidget> createState() =>
      _WorkableAudioPlayerWidgetState();
}

class _WorkableAudioPlayerWidgetState extends State<WorkableAudioPlayerWidget> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  late final StreamSubscription<PlayerState> _stateSubscription;
  late final StreamSubscription<void> _completeSubscription;

  PlayerState _playerState = PlayerState.stopped;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _stateSubscription = _audioPlayer.onPlayerStateChanged.listen((state) {
      if (mounted) setState(() => _playerState = state);
    });
    _completeSubscription = _audioPlayer.onPlayerComplete.listen((_) {
      if (mounted) setState(() => _playerState = PlayerState.stopped);
    });
  }

  Future<void> _toggleAudio() async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    try {
      if (_playerState == PlayerState.playing) {
        await _audioPlayer.pause();
      } else if (_playerState == PlayerState.paused) {
        await _audioPlayer.resume();
      } else {
        final audioData = await rootBundle.load('assets/audio/sample.wav');
        final audioBytes = audioData.buffer.asUint8List(
          audioData.offsetInBytes,
          audioData.lengthInBytes,
        );
        await _audioPlayer.play(
          BytesSource(audioBytes, mimeType: 'audio/wav'),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not play the audio sample: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _stateSubscription.cancel();
    _completeSubscription.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPlaying = _playerState == PlayerState.playing;
    final status = _isLoading
        ? 'Loading audio…'
        : isPlaying
        ? 'Playing sample tone'
        : _playerState == PlayerState.paused
        ? 'Paused'
        : 'Tap to play a sample tone';

    return Card(
      child: ListTile(
        leading: IconButton(
          tooltip: isPlaying ? 'Pause sample' : 'Play sample',
          icon: Icon(
            isPlaying ? Icons.pause_circle : Icons.play_circle,
            size: 36,
            color: Colors.indigo,
          ),
          onPressed: _isLoading ? null : _toggleAudio,
        ),
        title: const Text('Audio sample'),
        subtitle: Text(status),
        trailing: const Icon(Icons.headphones),
      ),
    );
  }
}
