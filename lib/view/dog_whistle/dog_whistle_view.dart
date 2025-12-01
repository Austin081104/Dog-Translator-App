import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DogWhistleView extends StatefulWidget {
  const DogWhistleView({super.key});

  @override
  State<DogWhistleView> createState() => _DogWhistleViewState();
}

class _DogWhistleViewState extends State<DogWhistleView> {
  final AudioPlayer _player = AudioPlayer();
  bool isPlaying = false;

  _togglePlayPause() async {
    const audioAsset = 'sounds/whistle.mp3';

    try {
      if (isPlaying) {
        await _player.pause();
      } else {
        // ✅ play local asset
        await _player.play(AssetSource(audioAsset));
      }

      setState(() {
        isPlaying = !isPlaying;
      });
    } catch (e) {
      debugPrint('Error playing audio: $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to play sound')));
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
          'Dog Whistle',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 251, 242),
        leading: IconButton(
          icon: const Icon(Icons.home, color: Colors.orange),
          onPressed: () =>  Get.back(),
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
            const SizedBox(height: 40),
            IconButton(
              iconSize: 80,
              icon: Icon(
                isPlaying ? Icons.pause_circle_filled : Icons.sports,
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
