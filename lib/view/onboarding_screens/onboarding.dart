import 'package:dog_translator/view/dashboard/dashboard_view.dart';
import 'package:dog_translator/view/onboarding_screens/onboarding_1.dart';
import 'package:dog_translator/view/onboarding_screens/onboarding_2.dart';
import 'package:dog_translator/view/onboarding_screens/onboarding_3.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final controller = PageController();
  bool isLastpage = false;
  //Shared refernce for Onboarding

  writedata() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('dashboardScreen', true);
    setState(() {});
  }

  getdata() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? seen = prefs.getBool('dashboardScreen');

    // If already seen → skip onboarding
    if (seen == true) {
      Get.offAll(() => const DashboardView());
    }
    setState(() {});
  }

  @override
  void initState() {
    getdata();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 251, 242),
      body: Container(
        padding: const EdgeInsets.only(bottom: 80),
        child: PageView(
          controller: controller,
          onPageChanged: (index) {
            setState(() {
              isLastpage = index == 2;
            });
          },
          children: const [
            Onboarding1(),
            Onboarding2(),
            Onboarding3(),
            // Termofuse(),
          ],
        ),
      ),
      bottomSheet: Container(
        color: const Color.fromARGB(255, 255, 251, 242),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        height: 80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () {
                controller.jumpToPage(2);
              },
              child: const Text(
                'SKIP',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
            SmoothPageIndicator(
              controller: controller,
              count: 3,
              effect: const WormEffect(activeDotColor: Colors.orange),
              onDotClicked: (index) {
                controller.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeIn,
                );
              },
            ),
            TextButton(
              onPressed: () {
                isLastpage
                    ? {writedata(), Get.to(() => const DashboardView())}
                    : controller.nextPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    );
              },
              child: Text(
                isLastpage ? 'Start' : 'Next',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
