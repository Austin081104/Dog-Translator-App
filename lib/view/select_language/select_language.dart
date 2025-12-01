import 'package:dog_translator/view/dashboard/dashboard_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectLanguage extends StatefulWidget {
  const SelectLanguage({super.key});

  @override
  State<SelectLanguage> createState() => _SelectLanguageState();
}

class _SelectLanguageState extends State<SelectLanguage> {
  String selectedLanguage = 'English';

  final List<Map<String, String>> languages = [
    {'name': 'English', 'flag': 'assets/flags/uk.png'},
    {'name': 'Hindi', 'flag': 'assets/flags/india.png'},
    {'name': 'Spanish', 'flag': 'assets/flags/spain.png'},
    {'name': 'French', 'flag': 'assets/flags/france.png'},
    {'name': 'Portuguese', 'flag': 'assets/flags/brazil.png'},
    {'name': 'Korean', 'flag': 'assets/flags/korea.png'},
    {'name': 'Russian', 'flag': 'assets/flags/russia.png'},
    {'name': 'Portuguese', 'flag': 'assets/flags/brazil.png'},
    {'name': 'Korean', 'flag': 'assets/flags/korea.png'},
    {'name': 'Russian', 'flag': 'assets/flags/russia.png'},
    {'name': 'French', 'flag': 'assets/flags/france.png'},
    {'name': 'Portuguese', 'flag': 'assets/flags/brazil.png'},
    {'name': 'Korean', 'flag': 'assets/flags/korea.png'},
    {'name': 'Russian', 'flag': 'assets/flags/russia.png'},
    {'name': 'Portuguese', 'flag': 'assets/flags/brazil.png'},
    {'name': 'Korean', 'flag': 'assets/flags/korea.png'},
    {'name': 'Russian', 'flag': 'assets/flags/russia.png'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 251, 242),
      body: Column(
        children: [
          const SizedBox(height: 40),
          const Center(
            child: Text(
              'Select Language',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 30),
          Container(
            height: 400,
            width: double.infinity,
            child: ListView.builder(
              itemCount: languages.length,
              itemBuilder: (context, i) {
                final lang = languages[i];
                // final isSelected =
                selectedLanguage == lang['name'];
                return RadioListTile<String>(
                  value: lang['name']!,
                  groupValue: selectedLanguage,
                  onChanged: (value) {
                    setState(() {
                      selectedLanguage = value!;
                    });
                  },
                  activeColor: Colors.orange,
                  title: Row(
                    children: [
                      Image.asset(
                        lang['flag']!,
                        width: 35,
                        height: 35,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 16),
                      Text(
                        lang['name']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          // Image.asset('assets/language/frame.png', height: 400, width: 390),
          const SizedBox(height: 50),
          GestureDetector(
            onTap: () {
              Get.to(() => const DashboardView());
            },
            child: Image.asset(
              'assets/language/button.png',
              height: 62,
              width: 180,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
      bottomSheet: Image.asset(
        'assets/language/bottom.png',
        height: 223,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}
