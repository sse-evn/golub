import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:golub/src/core/constant/constants.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/core/utils/extensions/context_extension.dart';
import 'package:golub/src/core/rest_client/src/dio_rest_client/src/rest_client_dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:golub/src/feature/communication/models/message_dto.dart';

import 'package:golub/src/feature/app/presentation/widgets/bouncy_button.dart';

class MessageBubble extends StatefulWidget {
  final MessageDTO message;
  final bool isMe;
  final bool animate;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isMe,
    this.animate = false,
  });

  @override
  State<MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<MessageBubble> with SingleTickerProviderStateMixin {
  static final Set<int> _animatedMessageIds = {};
  
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _opacityAnimation;
  bool _shouldAnimate = false;

  @override
  void initState() {
    super.initState();
    
    // Only animate if it's a new message that hasn't been animated yet and widget.animate is true
    if (widget.animate && (widget.message.id == null || !_animatedMessageIds.contains(widget.message.id))) {
      _shouldAnimate = true;
      if (widget.message.id != null) {
        _animatedMessageIds.add(widget.message.id!);
      }
    }

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    
    _opacityAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    if (_shouldAnimate) {
      _controller.forward();
    } else {
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bubble = BouncyButton(
      upperBound: 0.05,
      onTap: () {}, // Add a simple bounce effect on tap to make it dynamic
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: widget.isMe 
            ? const LinearGradient(
                colors: [Color(0xFF4DA6FF), AppColors.primary], // Beautiful gradient for sender
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ) 
            : const LinearGradient(
                colors: [Color.fromARGB(255, 64, 117, 169), Color.fromARGB(255, 106, 142, 175)], // Beautiful light grey gradient for receiver
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: Radius.circular(widget.isMe ? 20 : 6), // Sharper tail
            bottomRight: Radius.circular(widget.isMe ? 6 : 20),
          ),
          boxShadow: [
            BoxShadow(
              color: widget.isMe 
                  ? AppColors.primary.withValues(alpha: 0.25)
                  : Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, 4), // Soft, modern elevation
            ),
          ],
        ),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        child: Column(
          crossAxisAlignment: widget.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            if (widget.message.imageUrl != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: '${Constants.baseUrl}${widget.message.imageUrl}',
                    placeholder: (context, url) => Container(
                      height: 150,
                      color: widget.isMe ? Colors.white24 : AppColors.lightGrey,
                      child: const Center(child: CupertinoActivityIndicator()),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: 150,
                      color: widget.isMe ? Colors.white24 : AppColors.lightGrey,
                      child: const Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  ),
                ),
              ),
            if (widget.message.text != null && widget.message.text!.isNotEmpty)
              Text(
                widget.message.text!,
                style: AppTextStyles.fs16w400h1_6.copyWith(
                  color: Colors.white,
                  height: 1.4, // Better line height
                ),
              ),
            if (widget.message.voiceUrl != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: _AudioPlayerWidget(
                  url: '${Constants.baseUrl}${widget.message.voiceUrl}',
                  isMe: widget.isMe,
                ),
              ),
          ],
        ),
      ),
    );

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          alignment: widget.isMe ? Alignment.bottomRight : Alignment.bottomLeft,
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: child,
          ),
        );
      },
      child: bubble,
    );
  }
}

class _AudioPlayerWidget extends StatefulWidget {
  final String url;
  final bool isMe;

  const _AudioPlayerWidget({required this.url, required this.isMe});

  @override
  State<_AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<_AudioPlayerWidget> {
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  bool _isLoading = false;
  String? _localPath;

  @override
  void initState() {
    super.initState();
    _player.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state == PlayerState.playing;
        });
      }
    });
    _player.onDurationChanged.listen((duration) {
      if (mounted) {
        setState(() {
          _duration = duration;
        });
      }
    });
    _player.onPositionChanged.listen((position) {
      if (mounted) {
        setState(() {
          _position = position;
        });
      }
    });
  }

  Future<void> _prepareAndPlay() async {
    if (_localPath == null) {
      setState(() => _isLoading = true);
      try {
        final tempDir = await getTemporaryDirectory();
        final fileName = widget.url.split('/').last;
        final localFile = File('${tempDir.path}/$fileName');

        if (!await localFile.exists()) {
          final restClient = context.repository.restClient as RestClientDio;
          final dio = restClient.dioClient.dio;
          await dio.download(widget.url, localFile.path);
        }

        _localPath = localFile.path;
        await _player.setSourceDeviceFile(_localPath!);
      } catch (e) {
        debugPrint('Error downloading audio: $e');
        if (mounted) {
          setState(() => _isLoading = false);
        }
        return;
      }
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
    
    _player.play(DeviceFileSource(_localPath!));
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes;
    final seconds = d.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.isMe ? Colors.white : AppColors.primary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () {
            if (_isLoading) return;
            if (_isPlaying) {
              _player.pause();
            } else {
              _prepareAndPlay();
            }
          },
          child: _isLoading 
            ? SizedBox(
                width: 36, 
                height: 36, 
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CupertinoActivityIndicator(color: color),
                )
              )
            : Icon(
                _isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_filled_rounded,
                color: color,
                size: 36,
              ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 120,
              height: 4,
              child: LinearProgressIndicator(
                value: _duration.inMilliseconds > 0 ? _position.inMilliseconds / _duration.inMilliseconds : 0.0,
                backgroundColor: color.withValues(alpha: 0.3),
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _formatDuration(_position.inSeconds > 0 ? _position : _duration),
              style: TextStyle(
                color: color,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
