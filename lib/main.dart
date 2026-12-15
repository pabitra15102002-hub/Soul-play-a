import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'dart:io';

void main() {
  runApp(const SoulPlayAI());
}

class SoulPlayAI extends StatelessWidget {
  const SoulPlayAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> openVideo(BuildContext context) async {
    final file = await ImagePicker().pickVideo(
      source: ImageSource.gallery,
    );

    if (file != null && context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VideoPage(path: file.path),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080510),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text(
          'SOUL PLAY AI',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.purpleAccent,
          ),
        ),
        actions: const [
          Icon(Icons.settings),
          SizedBox(width: 18),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF7200C9),
                  Color(0xFF18052F),
                ],
              ),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              children: [
                const Text(
                  'Your Ideas...',
                  style: TextStyle(fontSize: 28),
                ),
                const Text(
                  'Our AI Magic!',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => openVideo(context),
                  icon: const Icon(Icons.add),
                  label: const Text('New Project'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'CREATE & EDIT',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              feature(Icons.smart_toy, 'AI Video Generator'),
              feature(Icons.image, 'Photo to Video'),
              feature(Icons.movie, 'Video Editor'),
              feature(Icons.music_note, 'Music Studio'),
              feature(Icons.auto_awesome, 'AI Tools'),
              feature(Icons.folder, 'My Projects'),
            ],
          ),
          const SizedBox(height: 25),
          const Text(
            '✨ SOUL PLAY AI',
            style: TextStyle(
              color: Colors.purpleAccent,
              fontSize: 20,
            ),
          ),
          const Text(
            'Create. Edit. Inspire.',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget feature(IconData icon, String title) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF21132F),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.purpleAccent),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.purpleAccent, size: 38),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class VideoPage extends StatefulWidget {
  final String path;

  const VideoPage({super.key, required this.path});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  late VideoPlayerController player;

  @override
  void initState() {
    super.initState();
    player = VideoPlayerController.file(File(widget.path))
      ..initialize().then((_) {
        if (mounted) setState(() {});
      });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Video Editor')),
      backgroundColor: const Color(0xFF080510),
      body: Center(
        child: player.value.isInitialized
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AspectRatio(
                    aspectRatio: player.value.aspectRatio,
                    child: VideoPlayer(player),
                  ),
                  IconButton(
                    iconSize: 45,
                    onPressed: () {
                      setState(() {
                        player.value.isPlaying
                            ? player.pause()
                            : player.play();
                      });
                    },
                    icon: Icon(
                      player.value.isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,
                    ),
                  ),
                ],
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}
