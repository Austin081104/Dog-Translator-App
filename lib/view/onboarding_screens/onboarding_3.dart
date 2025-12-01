import 'package:flutter/material.dart';

class Onboarding3 extends StatelessWidget {
  const Onboarding3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 251, 242),
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Image.asset('assets/onboarding1/top.png'),
              ),

              const SizedBox(height: 300),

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
            top: 54,
            left: 64,
            width: 270,
            height: 543,
            child: Image.asset('assets/onboarding3/dog.png'),
          ),
        ],
      ),
    );
  }
}
