import 'package:cached_network_image/cached_network_image.dart';
import 'package:dog_translator/controller/dog_sounds_controller.dart';
import 'package:dog_translator/view/dog_sounds/detail_sound_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DogSoundView extends StatelessWidget {
  DogSoundView({super.key});
  final controller = Get.put(DogSoundsController());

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
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: const Icon(Icons.home, color: Colors.orange),
        ),
      ),

      body: Column(
        children: [
          // 🔍 Search box
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: controller.filterSounds,
              decoration: InputDecoration(
                hintText: 'Search sounds...',
                prefixIcon: const Icon(Icons.search, color: Colors.orange),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 20,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.orange),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.orange),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(
                    color: Colors.deepOrange,
                    width: 2,
                  ),
                ),
              ),
            ),
          ),

          // 🐶 Grid of sounds
          Expanded(
            child: Obx(() {
              return controller.ofdata.isEmpty
                  ? const Center(
                    child: CircularProgressIndicator(color: Colors.orange),
                  )
                  : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),
                      itemCount: controller.filteredData.length,
                      itemBuilder: (context, i) {
                        final item = controller.filteredData[i];
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Get.to(
                                  () => DetailSoundView(
                                    name: item.postName,
                                    image: item.postImage,
                                    audio: item.postAudio,
                                  ),
                                );
                              },
                              child: CachedNetworkImage(
                                imageUrl: item.postImage ?? '',
                                imageBuilder:
                                    (context, imageProvider) => CircleAvatar(
                                      radius: 45,
                                      backgroundImage: imageProvider,
                                    ),
                                placeholder:
                                    (context, url) => CircleAvatar(
                                      radius: 45,
                                      backgroundColor: Colors.grey.shade200,
                                      child: const CircularProgressIndicator(
                                        color: Colors.orange,
                                      ),
                                    ),
                                errorWidget:
                                    (context, url, error) => CircleAvatar(
                                      radius: 45,
                                      backgroundColor: Colors.grey.shade300,
                                      child: const Icon(
                                        Icons.error,
                                        color: Colors.red,
                                      ),
                                    ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              item.postName ?? '',
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        );
                      },
                    ),
                  );
            }),
          ),
        ],
      ),
    );
  }
}
