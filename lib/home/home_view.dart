import 'package:flutter/material.dart';
import 'package:galaxy/constants/AppColors.dart';
import 'package:galaxy/home/controller/image_of_the_day_controller.dart';
import 'package:get/get.dart';

import '../profile/profile_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ImageOfTheDayController c = Get.find<ImageOfTheDayController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (c.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        if (c.imageData.isEmpty) {
          return Center(child: CircularProgressIndicator());
        }
        final photo = c.imageData.firstOrNull?.hdurl ?? '';
        final cleanText = (c.imageData.firstOrNull?.explanation ?? '')
            .replaceAll(RegExp(r'<[^>]*>'), '');

        return SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Cosmos Explorer",
                        style: Theme.of(context).textTheme.headlineLarge,
                        textAlign: TextAlign.start,
                      ),
                      GestureDetector(
                        onTap: () => Get.to(ProfileView()),
                        child: CircleAvatar(),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Discover Space",
                        style: Theme.of(context).textTheme.displayLarge,
                        textAlign: TextAlign.start,
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
          
                  Row(
                    children: [
                      Text(
                        "Picture of the Day",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
          
                  Container(
                    height: 300,
                    width: double.infinity,
                    alignment: Alignment.bottomCenter,
                    decoration: BoxDecoration(
                      image: photo.isNotEmpty
                          ? DecorationImage(
                              image: NetworkImage(photo),
                              fit: BoxFit.cover,
                            )
                          : null,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  c.imageData.firstOrNull?.title ?? "",
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  cleanText,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
