import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class Videoscreen extends StatefulWidget {
  const Videoscreen({super.key});

  @override
  State<Videoscreen> createState() => _VideoscreenState();
}

class _VideoscreenState extends State<Videoscreen> {
  late final VideoPlayerController _video;
  ChewieController? _chewiw;

  @override
  void initState() {
    super.initState();

    _video = VideoPlayerController.asset("assets/videos/aa.mp4");

    _video.addListener(() {
      if (_video.value.hasError) {
        debugPrint("VIDEO ERROR: ${_video.value.errorDescription}");
      }
    });

    _video.initialize().then((_) {
      _chewiw = ChewieController(
        videoPlayerController: _video,
        autoPlay: false,
        looping: false,
        allowPlaybackSpeedChanging: false,
      );

      setState(() {}); 
    });
  }

  @override
  void dispose() {
    _chewiw?.dispose();
    _video.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ready = _chewiw != null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: const Text(
          "SUSTAINABILITY VIDEO",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: ready
            ? AspectRatio(
                aspectRatio: _video.value.aspectRatio,
                child: Chewie(controller: _chewiw!),
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}
