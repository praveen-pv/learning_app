import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../apiManager/streak_api_manager.dart';
import '../../controller/streak_controller.dart';
import '../../models/streak_model.dart';

class StreakScreen extends StatelessWidget {
  StreakScreen({super.key});

  final StreakController controller = Get.put(StreakController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = controller.streakData.value!;

        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF9EF0F6), Color(0xFF7EE3EA)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Stack(
            children: [
              _pathLine(),
              _days(data.days),
              _currentDayPopup(),
            ],
          ),
        );
      }),
    );
  }


  Widget _pathLine() {
    return Positioned.fill(
      child: CustomPaint(
        painter: PathPainter(),
      ),
    );
  }

  Widget _days(List<StreakDay> days) {
    return Positioned.fill(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(days.length, (index) {
          final day = days[index];
          final isLeft = index.isEven;

          return Align(
            alignment: isLeft ? Alignment.centerLeft : Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: GestureDetector(
                onTap: () => controller.selectDay(day, index),
                child: _dayCircle(day),
              ),
            ),
          );
        }),
      ),
    );
  }


  Widget _currentDayPopup() {
    return Obx(() {
      final selected = controller.selectedDay.value;
      final index = controller.selectedIndex.value;

      if (selected == null) return const SizedBox();

      final screenHeight = MediaQuery.of(Get.context!).size.height;
      final top = (screenHeight / 8) * index + 80;

      return AnimatedPositioned(
        duration: const Duration(milliseconds: 300),
        top: top,
        left: MediaQuery.of(Get.context!).size.width * 0.25,


        child: KeyedSubtree(
          key: ValueKey(selected.id),
          child: _topicPopup(selected),
        ),
      );
    });
  }





  Widget _dayCircle(StreakDay day) {
    Color color;
    if (day.isCompleted) {
      color = const Color(0xFF0BB3B2);
    } else if (day.isCurrent) {
      color = const Color(0xFF10CFC9);
    } else {
      color = Colors.teal.shade200;
    }

    return Container(
      width: 72,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 4),
        ],
      ),
      child: Text(
        day.label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }



  Widget _topicPopup(StreakDay day) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 240,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF0BB3B2),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 8),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              day.topic.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(color: Colors.white54),

            ...day.topic.modules.map(
                  (m) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  m.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


}

class PathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(size.width * 0.3, 0);
    path.cubicTo(
      size.width * 0.1,
      size.height * 0.3,
      size.width * 0.9,
      size.height * 0.6,
      size.width * 0.3,
      size.height,
    );

    canvas.drawPath(
      path,
      paint..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
