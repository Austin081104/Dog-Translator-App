import 'package:dog_translator/view/dog_fake_call/dog_fakecall_view.dart';
import 'package:dog_translator/view/dog_sounds/dog_sound_view.dart';
import 'package:dog_translator/view/dog_training/dog_training_view.dart';
import 'package:dog_translator/view/dog_translator/dog_translator_view.dart';
import 'package:dog_translator/view/dog_whistle/dog_whistle_view.dart';
import 'package:dog_translator/view/onboarding_screens/onboarding.dart';
import 'package:dog_translator/view/widgets/dashboard_widget/drawer_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 251, 242),
      drawer: const Drawer(child: DrawerWidget()),
      appBar: AppBar(
        title: const Text(
          'Dog Voice Translator Prank ',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 251, 242),
        actions: [
          IconButton(
            onPressed: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              await prefs.remove('dashboardScreen');
              Get.offAll(() => const Onboarding());
            },
            icon: const Icon(Icons.logout_outlined),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  Get.to(() => DogTrainingView());
                },
                child: Container(
                  height: 227,
                  width: double.infinity,

                  decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 255, 251, 242),
                    image: DecorationImage(
                      image: AssetImage('assets/dashboard/group4.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(() => DogSoundView());
                    },
                    child: Container(
                      height: 170,
                      width: 178,
                      decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 255, 251, 242),
                        image: DecorationImage(
                          image: AssetImage('assets/dashboard/group2.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => DogTranslatorView());
                    },
                    child: Container(
                      height: 170,
                      width: 178,
                      decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 255, 251, 242),
                        image: DecorationImage(
                          image: AssetImage('assets/dashboard/group3.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              Image.asset(
                'assets/dashboard/image.png',
                height: 180,
                width: 350,
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(() => DogFakecallView());
                    },
                    child: Container(
                      height: 170,
                      width: 178,
                      decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 255, 251, 242),
                        image: DecorationImage(
                          image: AssetImage('assets/dashboard/group5.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => const DogWhistleView());
                    },
                    child: Container(
                      height: 170,
                      width: 178,
                      decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 255, 251, 242),
                        image: DecorationImage(
                          image: AssetImage('assets/dashboard/group1.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
