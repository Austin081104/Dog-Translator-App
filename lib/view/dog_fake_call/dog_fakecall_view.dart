import 'package:dog_translator/controller/fake_call_controller.dart';
import 'package:dog_translator/view/dog_fake_call/detail_call_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DogFakecallView extends StatelessWidget {
  DogFakecallView({super.key});

  final controller = Get.put(FakeCallController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 251, 242),
      appBar: AppBar(
        title: const Text(
          'Dog Call',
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
          //search box
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: controller.filterCalls,
              decoration: InputDecoration(
                hintText: 'Search dog calls...',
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

          Expanded(
            child: Obx(() {
              if (controller.filteredCalls.isEmpty) {
                return const Center(
                  child: Text(
                    'No matching results found',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                itemCount: controller.filteredCalls.length,
                itemBuilder: (context, i) {
                  final item = controller.filteredCalls[i];
                  return Column(
                    children: [
                      Card(
                        elevation: 5,
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: ListTile(
                            leading: CircleAvatar(
                              radius: 27,
                              backgroundImage: AssetImage(item.profileimage),
                            ),
                            title: Text(
                              item.name,
                              style: const TextStyle(fontSize: 20),
                            ),
                            trailing: IconButton(
                              onPressed: () {
                                Get.to(
                                  () => DetailCallView(
                                    profile: item.profileimage,
                                    blur: item.blurimage,
                                    call: item.callimage,
                                    name: item.name,
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.video_call,
                                color: Colors.orange,
                                size: 30,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                    ],
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
