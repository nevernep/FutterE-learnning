import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';


import '../services/progress_service.dart';
import '../models/lesson.dart';

class LessonPlayerScreen extends StatefulWidget {
  final Lesson lesson;
  final String courseId;

  const LessonPlayerScreen({
    super.key,
    required this.lesson,
    required this.courseId,
  });

  @override
  _LessonPlayerScreenState createState() => _LessonPlayerScreenState();
}

class _LessonPlayerScreenState extends State<LessonPlayerScreen> {
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();
    if (widget.lesson.type == 'video') {
      _videoController =
          VideoPlayerController.network(widget.lesson.contentUrl);
      _chewieController =
          ChewieController(videoPlayerController: _videoController!);
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progressService =
        Provider.of<ProgressService>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text(widget.lesson.title)),
      body: widget.lesson.type == 'video'
          ? Column(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: _chewieController != null
                      ? Chewie(controller: _chewieController!)
                      : const Center(child: CircularProgressIndicator()),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () async {
                    await progressService.markCompleted(
                        widget.courseId, widget.lesson.id);
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Marked as completed')),
                      );
                    }
                  },
                  child: const Text('Mark Completed'),
                ),
              ],
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Text(widget.lesson.contentUrl),
            ),
    );
  }
}
