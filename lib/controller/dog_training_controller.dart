// import 'package:dog_translator/helper/api_manager.dart';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dog_translator/modal/dog_training_modal.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class DogTrainingController extends GetxController {
  RxList<DogTraining> ofdata = <DogTraining>[].obs;
  @override
  void onInit() {
    getnetworkconnectivity(); // ✅ Correct
    super.onInit();
  }

  getdata() async {
    // var response = await ApiManager.getdata(url: 'url');
    // ofdata.value = DogTraining.ofdata(response);
    // print(ofdata);
    try {
      var response = await http.get(
        Uri.parse(
          'https://appy.trycatchtech.com/v3/dog_translator/trainings_list',
        ),
      );

      if (response.statusCode == 200) {
        final SharedPreferences prefs = await SharedPreferences.getInstance();

        // Save full API response to offline storage
        await prefs.setString('training_api', response.body);
        ofdata.value = DogTraining.ofdata(jsonDecode(response.body));
      }
    } catch (e) {
      print(e.toString());
    }
  }

  // 📁 Load Offline Data
  getofflinedata() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      String response = prefs.getString('training_api') ?? '';

      if (response.isNotEmpty) {
        ofdata.value = DogTraining.ofdata(jsonDecode(response)); // ✅ FIXED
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
