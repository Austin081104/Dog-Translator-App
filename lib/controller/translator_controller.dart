import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dog_translator/modal/translator_modal.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class TranslatorController extends GetxController {
  RxList<TranslatorModal> ofdata = <TranslatorModal>[].obs; // all data

  @override
  void onInit() {
    getnetworkconnectivity();
    super.onInit();
  }

  getdata() async {
    try {
      var response = await http.get(
        Uri.parse(
          'https://appy.trycatchtech.com/v3/dog_translator/voice_translator_list',
        ),
      );

      if (response.statusCode == 200) {
        final SharedPreferences prefs = await SharedPreferences.getInstance();

        // Save full API response to offline storage
        await prefs.setString('translator_api', response.body);

        ofdata.value = TranslatorModal.ofdata(jsonDecode(response.body));
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> getofflinedata() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      String response = prefs.getString('translator_api') ?? '';

      if (response.isNotEmpty) {
        ofdata.value = TranslatorModal.ofdata(jsonDecode(response)); // ✅ FIXED
      }
    } catch (e) {
      print('OFFLINE ERROR: $e');
    }
  }

  // 🔌 Network Check
  Future<void> getnetworkconnectivity() async {
    final List<ConnectivityResult> connectivityResult =
        await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      print('📴 No Internet → Loading Offline Data');
      await getofflinedata();
    } else {
      print('📶 Internet Available → Fetching API');
      await getdata();
    }
  }
}
