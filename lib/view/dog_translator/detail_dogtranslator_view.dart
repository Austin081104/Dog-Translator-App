import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailDogtranslatorView extends StatefulWidget {
  final String? name, audio;

  const DetailDogtranslatorView({
    required this.audio,
    required this.name,
    super.key,
  });

  @override
  State<DetailDogtranslatorView> createState() =>
      _DetailDogtranslatorViewState();
}

class _DetailDogtranslatorViewState extends State<DetailDogtranslatorView> {
  final AudioPlayer _player = AudioPlayer();
  bool isPlaying = false;
  bool isLoading = false;

  Future<void> _togglePlayPause() async {
    final audioUrl = widget.audio;

    if (audioUrl == null || audioUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No audio available for this sound')),
      );
      return;
    }

    if (!audioUrl.startsWith('http')) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid audio URL')));
      return;
    }

    try {
      setState(() => isLoading = true);

      if (isPlaying) {
        await _player.pause();
      } else {
        await _player.play(UrlSource(audioUrl));
      }

      setState(() {
        isPlaying = !isPlaying;
      });
    } catch (e) {
      debugPrint('Error playing audio: $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to play sound')));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 251, 242),
      appBar: AppBar(
        title: const Text(
          'Translator',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 251, 242),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_circle_left_outlined,
            color: Colors.black,
          ),
          onPressed: () => Get.back(),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const CircleAvatar(
              radius: 140,
              backgroundColor: Color.fromARGB(255, 254, 237, 209),
              child: CircleAvatar(
                radius: 110,
                backgroundColor: Color.fromARGB(255, 254, 214, 162),
                child: CircleAvatar(
                  radius: 80,
                  backgroundImage: AssetImage('assets/fakecall/profile1.png'),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              widget.name ?? '',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
            const SizedBox(height: 30),

            IconButton(
              iconSize: 80,
              icon: Icon(
                isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                color: Colors.orangeAccent,
              ),
              onPressed: _togglePlayPause,
            ),
          ],
        ),
      ),
      bottomSheet: Image.asset(
        'assets/dashboard/bottom.png',
        width: double.infinity,
        fit: BoxFit.fitWidth,
      ),
    );
  }
}
