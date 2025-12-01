import 'package:dog_translator/modal/fake_call_modal.dart';
import 'package:get/get.dart';

class FakeCallController extends GetxController {
  RxList<FakeCallModal> allCalls = <FakeCallModal>[].obs;
  RxList<FakeCallModal> filteredCalls = <FakeCallModal>[].obs;
  RxString query = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadFakeCalls();
  }

  void loadFakeCalls() {
    // Load your static fake call data here
    allCalls.assignAll([
      FakeCallModal(
        profileimage: 'assets/fakecall/profile1.png',
        name: 'Husky',
        blurimage: 'assets/fakecall/blurimage.png',
        callimage: 'assets/fakecall/callimage.png',
      ),
      FakeCallModal(
        profileimage: 'assets/fakecall/profile2.png',
        name: 'Labrador',
        blurimage: 'assets/fakecall/blurimage1.png',
        callimage: 'assets/fakecall/callimage1.png',
      ),
      FakeCallModal(
        profileimage: 'assets/fakecall/profile3.png',
        name: 'Golden',
        blurimage: 'assets/fakecall/blurimage2.png',
        callimage: 'assets/fakecall/callimage2.png',
      ),
      FakeCallModal(
        profileimage: 'assets/fakecall/profile4.png',
        name: 'Shih Tzu',
        blurimage: 'assets/fakecall/blurimage3.png',
        callimage: 'assets/fakecall/callimage3.png',
      ),
      FakeCallModal(
        profileimage: 'assets/fakecall/profile1.png',
        name: 'Chihuahua',
        blurimage: 'assets/fakecall/blurimage.png',
        callimage: 'assets/fakecall/callimage.png',
      ),
    ]);

    filteredCalls.assignAll(allCalls);
  }

  void filterCalls(String searchText) {
    query.value = searchText;
    if (searchText.trim().isEmpty) {
      filteredCalls.assignAll(allCalls);
    } else {
      filteredCalls.assignAll(
        allCalls.where(
          (item) => item.name.toLowerCase().contains(searchText.toLowerCase()),
        ),
      );
    }
  }
}
