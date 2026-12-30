
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:galaxy/constants/AppColors.dart';
import 'package:galaxy/onboarding/onboarding_controller.dart';
import 'package:galaxy/onboarding/onboarding_model.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<OnboardingController>();

    return Scaffold(
      body: Stack(
        children :[PageView.builder(
          controller: c.p,
          onPageChanged: c.pageChanged,
          itemCount: onboardingPages.length,

          itemBuilder: (context, i) {
            final page = onboardingPages[i];

            return Stack(
              children: [
                Positioned.fill(
                  child: SvgPicture.asset(
                    page.image,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 8,
                  child: SafeArea(
                    child: TextButton(
                      onPressed: c.lastPage,
                      child: Text(
                        'Skip',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 300,
                  left: 18,
                  right: 18,
                  child: Text(
                    page.title,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                ),
                Positioned(
                  bottom: 180,
                  left: 18,
                  right: 18,
                  child: Text(
                    page.desc,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                ),
              ],
            );
          },

        ),
          Positioned(
            bottom: 45,
            left: 18,
            child: SafeArea(
              child: SmoothPageIndicator(
                controller: c.p,
                count: onboardingPages.length,
                effect: const WormEffect(
                  dotHeight: 8,
                  dotWidth: 8,
                  activeDotColor: Colors.white,
                  dotColor: Colors.grey,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 100,
            right: 8,
            child: SafeArea(
              child: GestureDetector(
                onTap: c.nextPage,
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),]

      ),
    );
  }
}
