import 'package:dog_translator/view/dog_fake_call/dog_fakecall_view.dart';
import 'package:dog_translator/view/dog_sounds/dog_sound_view.dart';
import 'package:dog_translator/view/dog_training/dog_training_view.dart';
import 'package:dog_translator/view/dog_translator/dog_translator_view.dart';
import 'package:dog_translator/view/dog_whistle/dog_whistle_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: const Icon(
                  Icons.arrow_circle_left,
                  color: Colors.orange,
                  size: 40,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Column(
            children: [
              GestureDetector(
                onTap: () {
                  Get.back();
                  Get.to( DogTranslatorView());
                },
                child: const ListTile(
                  leading: Icon(Icons.g_translate, color: Colors.orange),
                  title: Text('Dog Voice Translator'),
                ),
              ),
              const SizedBox(height: 10),

              GestureDetector(
                onTap: () {
                  Get.back();
                  Get.to(DogSoundView());
                },
                child: const ListTile(
                  leading: Icon(Icons.campaign, color: Colors.orange),
                  title: Text('Dog Sounds'),
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  Get.back();
                  Get.to(DogTrainingView());
                },
                child: const ListTile(
                  leading: Icon(Icons.pets, color: Colors.orange),
                  title: Text('Training'),
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  Get.back();
                  Get.to(DogFakecallView());
                },
                child: const ListTile(
                  leading: Icon(Icons.video_call, color: Colors.orange),
                  title: Text('Fake Call'),
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  Get.back();
                  Get.to(const DogWhistleView());
                },
                child: const ListTile(
                  leading: Icon(Icons.sports, color: Colors.orange),
                  title: Text('Whistle'),
                ),
              ),

              const SizedBox(height: 10),
              const Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(18.0),
                    child: Text(
                      'More',

                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                  ),
                ],
              ),

              const ListTile(
                leading: Icon(Icons.privacy_tip, color: Colors.orange),
                title: Text('Privacy Policy'),
              ),
              const ListTile(
                leading: Icon(Icons.contrast, color: Colors.orange),
                title: Text('Terms and Condition', softWrap: true),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
