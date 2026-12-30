import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:galaxy/constants/AppColors.dart';
import 'package:galaxy/splash_screen/splash_controller.dart';
import 'package:get/get.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  final c = Get.find<SplashController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SvgPicture.asset(
            "assets/images/onboarding_1.svg",
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.42,
            left: MediaQuery.sizeOf(context).height * 0.18,
            child: Icon(Icons.rocket_launch, color: Colors.white, size: 54),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.50,
            left: MediaQuery.sizeOf(context).height * 0.15,
            child: Text(
              " Cosmos \nExplorer",
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ),
        ],
      ),
    );
  }
}
