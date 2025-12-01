import 'package:flutter/material.dart';

class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 251, 242),
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 165, left: 70),
                child: Image.asset('assets/onboarding2/top1.png'),
              ),
              const SizedBox(height: 60),
              const Text(
                'Amazing Dog Trainer',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Unlock the sceret language of dogs,train\nthem efficiently,& get theirattention with\nour whistle feature!',
                style: TextStyle(fontSize: 16, color: Colors.grey.shade500),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
            ],
          ),
          Positioned(
            top: 65,
            left: 56,
            height: 560,
            width: 278,
            child: Image.asset(
              'assets/onboarding2/girl.png',
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
