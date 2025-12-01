import 'package:dog_translator/controller/translator_controller.dart';
import 'package:dog_translator/view/dog_translator/detail_dogtranslator_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DogTranslatorView extends StatelessWidget {
  DogTranslatorView({super.key});

  final controller = Get.put(TranslatorController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 251, 242),
      appBar: AppBar(
        title: const Text(
          'Translator',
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
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: ListView.builder(
                itemCount: controller.ofdata.length,
                itemBuilder: (context, i) {
                  //  final item = controller.ofdata[i];
                  return Column(
                    children: [
                      Card(
                        color: Colors.white,
                        elevation: 5,

                        child: ListTile(
                         
                          leading: const CircleAvatar(
                            radius: 25,
                            backgroundImage: AssetImage(
                              'assets/fakecall/profile1.png',
                            ),
                          ),
                          title: Text(controller.ofdata[i].postName ?? ''),
                          trailing: GestureDetector(
                            onTap: () {
                              Get.to(
                                () => DetailDogtranslatorView(
                                  name: controller.ofdata[i].postName,
                                  audio: controller.ofdata[i].postAudio,
                                ),
                              );
                            },
                            child: const CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.orange,
                              child: Icon(
                                Icons.play_arrow_outlined,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                    ],
                  );
                },
              ),
            );
      }),
    );
  }
}
