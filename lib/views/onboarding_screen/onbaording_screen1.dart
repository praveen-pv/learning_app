import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/onboarding_controller.dart';
import '../../core/common/app_primary_button.dart';
import '../../core/common/image.dart';
import '../../widgets/curved_design.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final controller = Get.put(OnboardingController());

  final titles = [
    "Smarter Learning\nStarts Here",
    "Learn. Practice.\nSucceed."
  ];

  final descriptions = [
    "Personalized lessons that adapt to your pace and goals.",
    "Structured content, mock tests, and progress tracking in one place."
  ];

  final images = [
    AppImages.onboardingImg1,
    AppImages.onboardingImg2,
  ];

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xff00A9B5),
      body: Stack(
        children: [
          /// 🔹 BACKGROUND IMAGES
          PageView.builder(
            controller: controller.pageController,
            onPageChanged: controller.onPageChanged,
            itemCount: 2,
            itemBuilder: (_, index) {
              return Image.asset(
                images[index],
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              );
            },
          ),

          /// 🔹 WHITE CURVED PANEL
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ClipPath(
              clipper: CurvedClipper(),
              child: Container(
                height: h * 0.48,
                color: Colors.white,
                child: Obx(() => Padding(
                  padding: EdgeInsets.only(
                    left: 24,
                    right: 24,
                    top: 80,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                  ),
                  child: SingleChildScrollView( // Added scrollable container
                    physics: const BouncingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: h * 0.48 - 104, // Account for padding
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          /// TITLE
                          Text(
                            titles[controller.currentIndex.value],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 10),

                          /// DESCRIPTION
                          Text(
                            descriptions[controller.currentIndex.value],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.grey,
                              height: 1.4,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 18),

                          /// DOT INDICATOR
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              2,
                                  (i) => AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                height: 8,
                                width: controller.currentIndex.value == i ? 22 : 8,
                                decoration: BoxDecoration(
                                  color: controller.currentIndex.value == i
                                      ? const Color(0xff00A9B5)
                                      : Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),

                          /// BUTTON
                          SizedBox(
                            width: double.infinity,
                            child: AppPrimaryButton(
                              buttonText: controller.currentIndex.value == 0
                                  ? "Next"
                                  : "Get Started",
                              onpress: controller.currentIndex.value == 0
                                  ? controller.nextPage
                                  : controller.goToHome,
                            ),
                          ),

                          const SizedBox(height: 14),

                          /// SKIP (only show on first screen)
                          if (controller.currentIndex.value == 0)
                            GestureDetector(
                              onTap: controller.goToHome,
                              child: const Text(
                                "Skip",
                                style: TextStyle(
                                  color: Color(0xff00A9B5),
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                )),
              ),
            ),
          ),

          /// 🔹 CENTER ICON (PERFECT OVERLAP)
          Positioned(
            bottom: h * 0.48 - 28,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  color: const Color(0xff00A9B5),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.star,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}