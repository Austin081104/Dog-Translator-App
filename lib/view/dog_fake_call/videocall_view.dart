import 'package:dog_translator/view/dashboard/dashboard_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VideocallView extends StatelessWidget {
  final String? callimage;
  const VideocallView({required this.callimage, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(callimage ?? ''),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 180),
                      child: Image.asset('assets/fakecall/time.png'),
                    ),
                    Image.asset('assets/fakecall/girl.png'),
                  ],
                ),
              ),

              GestureDetector(
                onTap: () => Get.offAll(() => const DashboardView()),
                child: Image.asset('assets/fakecall/call.png'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
