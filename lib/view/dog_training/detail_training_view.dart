import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailTrainingView extends StatelessWidget {
  final String? image, description, title;
  const DetailTrainingView({
    this.description,
    this.image,
    this.title,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 251, 242),
      appBar: AppBar(
        title: const Text(
          'Dog Training',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 251, 242),
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_circle_left_outlined,
            color: Colors.black,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: image ?? '',
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,

                  // Placeholder while loading
                  placeholder:
                      (context, url) => Container(
                        width: double.infinity,
                        height: 250,
                        color: Colors.grey.shade200,
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Colors.orange,
                          ),
                        ),
                      ),

                  // Error widget when image fails
                  errorWidget:
                      (context, url, error) => Container(
                        width: double.infinity,
                        height: 250,
                        color: Colors.grey.shade300,
                        child: const Icon(
                          Icons.broken_image,
                          size: 40,
                          color: Colors.red,
                        ),
                      ),
                ),

                Container(
                  width: double.infinity,
                  height: 250,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.center,
                      colors: [
                        Color.fromARGB(
                          180,
                          255,
                          165,
                          0,
                        ), // semi-transparent orange
                        Colors.transparent, // fade to clear
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            Text(
              title ?? '',
              style: const TextStyle(
                fontSize: 25,
                color: Colors.orangeAccent,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                description ?? '',
                softWrap: true,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 30),

            Image.asset('assets/dashboard/training.png'),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
