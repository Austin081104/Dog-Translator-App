import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dog_translator/modal/dog_sounds_modal.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class DogSoundsController extends GetxController {
  RxList<DogSounds> ofdata = <DogSounds>[].obs;
  RxList<DogSounds> filteredData = <DogSounds>[].obs;
  RxString query = ''.obs;

  @override
  void onInit() {
    getnetworkconnectivity(); // ✅ Correct
    super.onInit();
  }

  // 🌐 API Fetch
  Future<void> getdata() async {
    try {
      var response = await http.get(
        Uri.parse(
          'https://appy.trycatchtech.com/v3/dog_translator/all_sound_list',
        ),
      );

      if (response.statusCode == 200) {
        final SharedPreferences prefs = await SharedPreferences.getInstance();

        // Save full API response to offline storage
        await prefs.setString('api', response.body);

        ofdata.value = DogSounds.ofdata(jsonDecode(response.body));
        filteredData.assignAll(ofdata);
      }
    } catch (e) {
      print('API ERROR: $e');
    }
  }

  // 📁 Load Offline Data
  Future<void> getofflinedata() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      String response = prefs.getString('api') ?? '';

      if (response.isNotEmpty) {
        ofdata.value = DogSounds.ofdata(jsonDecode(response)); // ✅ FIXED
        filteredData.assignAll(ofdata);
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

  // 🔍 Search Function
  void filterSounds(String searchText) {
    query.value = searchText;

    if (searchText.isEmpty) {
      filteredData.value = ofdata;
    } else {
      filteredData.value =
          ofdata
              .where(
                (sound) => sound.postName!.toLowerCase().contains(
                  searchText.toLowerCase(),
                ),
              )
              .toList();
    }
  }
}
