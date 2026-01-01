import 'package:get/get.dart';

import '../apiManager/streak_api_manager.dart';
import '../models/streak_model.dart';

class StreakController extends GetxController {
  var isLoading = true.obs;
  Rxn<StreakResponse> streakData = Rxn();

  Rxn<StreakDay> selectedDay = Rxn<StreakDay>();
  RxInt selectedIndex = 0.obs; // 🔑 NEW

  @override
  void onInit() {
    super.onInit();
    fetchStreak();
  }

  Future<void> fetchStreak() async {
    try {
      isLoading(true);
      streakData.value = await StreakApiManager.getStreakData();

      final index = streakData.value!.days
          .indexWhere((e) => e.isCurrent);

      selectedIndex.value = index;
      selectedDay.value = streakData.value!.days[index];
    } finally {
      isLoading(false);
    }
  }

  void selectDay(StreakDay day, int index) {
    selectedDay.value = day;
    selectedIndex.value = index;
  }
}
