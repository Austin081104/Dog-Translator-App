import 'package:flutter/material.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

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

              const SizedBox(height: 320),

              const Text(
                'Translate your pups bark!',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Communicate with your furry friend &\ndecode your dogs toughts like never before!',
                style: TextStyle(fontSize: 16, color: Colors.grey.shade500),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
            ],
          ),
          Positioned(
            top: 18,
            left: 45,
            height: 600,
            width: 301,
            child: Image.asset('assets/onboarding1/dog.png'),
          ),
        ],
      ),
    );
  }
}
