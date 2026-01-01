import 'package:get/get.dart';

import '../apiManager/homeApiManager.dart';
import '../models/homepage_model.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var homeData = Rxn<HomeResponse>();

  var selectedCategoryIndex = 0.obs;

  void changeCategory(int index) {
    selectedCategoryIndex.value = index;
  }
  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  Future<void> fetchHomeData() async {
    try {
      isLoading(true);
      homeData.value = await HomeApiManager.getHomeData();
    } catch (e) {
      print("Controller Error: $e");
    } finally {
      isLoading(false);
    }
  }
}
