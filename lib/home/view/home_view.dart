import 'package:flutter/material.dart';
import 'package:galaxy/constants/AppColors.dart';
import 'package:galaxy/home/controller/image_of_the_day_controller.dart';
import 'package:galaxy/home/controller/three_image_controller.dart';
import 'package:galaxy/home/view/download_image_view.dart';
import 'package:galaxy/home/view/image_of_the_day_detail_view.dart';
import 'package:get/get.dart';

import '../../profile/profile_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ImageOfTheDayController c = Get.find<ImageOfTheDayController>();
  final ThreeImageController c2 = Get.find<ThreeImageController>();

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
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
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
              
                  GestureDetector(
                    onTap: () => Get.to(
                      ImageOfTheDayDetailView(
                        i: c.imageData.first.hdurl ?? "",
                        t: c.imageData.firstOrNull?.title ?? "",
                        t2: cleanText,
                      ),
                    ),
                    child: Container(
                      height: MediaQuery.sizeOf(context).height * 0.3,
                      width: double.infinity,
                      alignment: Alignment.bottomCenter,
                      decoration: BoxDecoration(
                        border: BoxBorder.all(color: AppColors.card),
                        image: photo.isNotEmpty
                            ? DecorationImage(
                                image: NetworkImage(photo),
                                fit: BoxFit.cover,
                              )
                            : null,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      foregroundDecoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.25),
                          ],
                        ),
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
                                        .displayMedium,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    cleanText,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 17,
                                    ),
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
                  ),
              
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Nasa Gallery",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height*0.45,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: c2.threeImage.value?.collection?.items?.length,
                        itemBuilder: (BuildContext context, i) {
                          final imageUrl = c2.threeImage.value?.collection?.items?[i].links?.first.href ??'';
                          return GestureDetector(
                            onTap: ()=>Get.to(()=>DownloadImageView(i: imageUrl)),
                            child: Container(
                              decoration: BoxDecoration(
                                border: BoxBorder.all(color: AppColors.card),
                                borderRadius: BorderRadius.circular(15)
                              ),
                              width: MediaQuery.of(context).size.width * 0.6,
                              margin: const EdgeInsets.only(right: 15),
                              child: ClipRRect(
                                clipBehavior: Clip.antiAlias,
                                borderRadius: BorderRadius.circular(15),
                                child: Image.network(
                                  imageUrl,
                                  fit: BoxFit.cover,
                                ),
                              ),
                                    
                            ),
                          );
                        },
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
