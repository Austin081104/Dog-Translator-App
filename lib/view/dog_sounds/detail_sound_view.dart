import 'package:audioplayers/audioplayers.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class DetailSoundView extends StatefulWidget {
  final String? image;
  final String? name;
  final String? audio;

  const DetailSoundView({this.audio, this.image, this.name, super.key});

  @override
  State<DetailSoundView> createState() => _DetailSoundViewState();
}

class _DetailSoundViewState extends State<DetailSoundView> {
  final AudioPlayer _player = AudioPlayer();
  bool isPlaying = false;
  bool isLoading = false;

  _togglePlayPause() async {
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
          'All Sounds',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 251, 242),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_circle_left_outlined,
            color: Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30),
            CircleAvatar(
              radius: 140,
              backgroundColor: const Color.fromARGB(255, 254, 237, 209),
              child: CircleAvatar(
                radius: 110,
                backgroundColor: const Color.fromARGB(255, 254, 214, 162),
                child: CachedNetworkImage(
                  imageUrl: widget.image ?? '',
                  imageBuilder:
                      (context, imageProvider) => CircleAvatar(
                        radius: 80,
                        backgroundImage: imageProvider,
                      ),
                  placeholder:
                      (context, url) => const CircleAvatar(
                        radius: 80,
                        backgroundImage: AssetImage(
                          'assets/images/placeholder.png',
                        ),
                      ),
                  errorWidget:
                      (context, url, error) => CircleAvatar(
                        radius: 80,
                        backgroundColor: Colors.grey.shade300,
                        child: const Icon(Icons.error, color: Colors.red),
                      ),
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
