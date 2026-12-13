import 'dart:async';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class WorkableVideoPlayerWidget extends StatefulWidget {
  const WorkableVideoPlayerWidget({super.key});

  @override
  State<WorkableVideoPlayerWidget> createState() =>
      _WorkableVideoPlayerWidgetState();
}

class _WorkableVideoPlayerWidgetState extends State<WorkableVideoPlayerWidget> {
  late final VideoPlayerController _controller;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      ),
    );
    unawaited(_initializeVideo());
  }

  Future<void> _initializeVideo() async {
    try {
      await _controller.initialize();
      if (mounted) setState(() {});
    } catch (_) {
      if (mounted) {
        setState(() {
          _errorMessage = 'Video could not load. Check your internet connection.';
        });
      }
    }
  }

  Future<void> _togglePlayback() async {
    if (!_controller.value.isInitialized) return;

    try {
      if (_controller.value.isPlaying) {
        await _controller.pause();
      } else {
        await _controller.play();
      }
      if (mounted) setState(() {});
    } catch (_) {
      if (mounted) {
        setState(() => _errorMessage = 'Video playback failed.');
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_errorMessage != null) {
      return Center(child: Text(_errorMessage!));
    }

    if (!_controller.value.isInitialized) {
      return const SizedBox(
        height: 180,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: VideoPlayer(_controller),
        ),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: _togglePlayback,
          icon: Icon(
            _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
          ),
          label: Text(
            _controller.value.isPlaying ? 'Pause video' : 'Play video',
          ),
        ),
      ],
    );
  }
}
