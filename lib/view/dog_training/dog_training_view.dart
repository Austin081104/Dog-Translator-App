import 'package:cached_network_image/cached_network_image.dart';
import 'package:dog_translator/controller/dog_training_controller.dart';
import 'package:dog_translator/view/dog_training/detail_training_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DogTrainingView extends StatelessWidget {
  DogTrainingView({super.key});
  final controller = Get.put(DogTrainingController());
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
          child: const Icon(Icons.home, color: Colors.orange),
        ),
      ),

      body: Obx(() {
        return controller.ofdata.isEmpty
            ? const Center(
              child: CircularProgressIndicator(color: Colors.orange),
            )
            : Padding(
              padding: const EdgeInsets.all(10.0),
              child: ListView.builder(
                itemCount: controller.ofdata.length,
                itemBuilder: (context, i) {
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.to(
                            () => DetailTrainingView(
                              image: controller.ofdata[i].postImage,
                              description: controller.ofdata[i].description,
                              title: controller.ofdata[i].title,
                            ),
                          );
                        },
                        child: Card(
                          elevation: 5,
                          child: Container(
                            // margin: const EdgeInsets.symmetric(
                            //   vertical: 10,
                            //   horizontal: 12,
                            // ),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  //  ofimage != null && ofimage!.isNotEmpty
                                  controller.ofdata[i].postImage == null ||
                                          controller
                                              .ofdata[i]
                                              .postImage!
                                              .isEmpty
                                      ? Container(
                                        height: 130,
                                        width: 130,
                                        color: Colors.white,
                                      )
                                      : ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              controller.ofdata[i].postImage ??
                                              '',
                                          height: 130,
                                          width: 130,
                                          fit: BoxFit.cover,

                                          // Placeholder while loading
                                          placeholder:
                                              (context, url) => Container(
                                                height: 130,
                                                width: 130,
                                                color: Colors.grey.shade200,
                                                child: const Center(
                                                  child:
                                                      CircularProgressIndicator(
                                                        color: Colors.orange,
                                                      ),
                                                ),
                                              ),

                                          // Error widget if image fails
                                          errorWidget:
                                              (context, url, error) =>
                                                  Container(
                                                    height: 130,
                                                    width: 130,
                                                    color: Colors.grey.shade300,
                                                    child: const Icon(
                                                      Icons.error,
                                                      color: Colors.red,
                                                    ),
                                                  ),
                                        ),
                                      ),

                                  const SizedBox(width: 12),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // 🏷️ Title
                                        Text(
                                          controller.ofdata[i].title ??
                                              'No Title',
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.orange,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),

                                        const SizedBox(height: 8),

                                        // 📝 Description (2–3 lines only)
                                        Text(
                                          controller.ofdata[i].description ??
                                              'No description available.',
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Colors.black54,
                                            height: 1.4,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  );
                },
              ),
            );
      }),
    );
  }
}
