import 'package:audioplayers/audioplayers.dart';
import 'package:dog_translator/view/dog_fake_call/videocall_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailCallView extends StatefulWidget {
  final String? call, blur, name, profile;

  const DetailCallView({
    this.name,
    this.blur,
    this.call,
    this.profile,
    super.key,
  });

  @override
  State<DetailCallView> createState() => _DetailCallViewState();
}

class _DetailCallViewState extends State<DetailCallView> {
  final AudioPlayer barkPlayer = AudioPlayer();

  Future<void> playBarkSound() async {
    await barkPlayer.play(AssetSource('sounds/bark.mp3'));
  }

  @override
  void dispose() {
    barkPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(widget.blur ?? ''),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 60),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Image.asset(widget.profile ?? ''),
                  const SizedBox(height: 20),
                  Text(
                    widget.name ?? '',
                    style: const TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Incoming video call....',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // ❌ Reject
                    GestureDetector(
                      onTap: () {
                        Get.back();
                        // Get.offAll(() => const DashboardView());
                      },
                      child: Image.asset('assets/fakecall/red.png'),
                    ),

                    // ✅ Accept = Play sound then go to video screen
                    GestureDetector(
                      onTap: () async {
                        await playBarkSound();
                        Get.to(() => VideocallView(callimage: widget.call));
                      },
                      child: Image.asset('assets/fakecall/green.png'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
