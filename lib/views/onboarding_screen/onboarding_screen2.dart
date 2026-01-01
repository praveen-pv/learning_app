// screens/onboarding/onboarding_page2.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/onboarding_controller.dart';
import '../../core/common/app_primary_button.dart';
import '../../core/common/image.dart';


class OnboardingPage2 extends StatelessWidget {
  OnboardingPage2({super.key});

  final controller = Get.find<OnboardingController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// IMAGE SECTION
            Expanded(
              flex: 6,
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xff00A9B5),
                ),
                child: Image.asset(
                  AppImages.onboardingImg2,
                  fit: BoxFit.cover,
                ),
              ),
            ),
        
            /// CONTENT SECTION
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Learn. Practice.\nSucceed.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Structured content, mock tests, and progress tracking in one place.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 30),
        
                    AppPrimaryButton(
                      buttonText: "Next",
                      onpress: controller.goToHome,
                    ),
        
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: controller.goToHome,
                      child: const Text(
                        "Skip",
                        style: TextStyle(
                          color: Color(0xff00A9B5),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
