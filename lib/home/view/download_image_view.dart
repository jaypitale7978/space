import 'package:flutter/material.dart';
import 'package:galaxy/constants/AppColors.dart';
import 'package:galaxy/home/controller/download_image_controller.dart';
import 'package:get/get.dart';

class DownloadImageView extends StatelessWidget {
  final String i;

  const DownloadImageView({super.key, required this.i});

  @override
  Widget build(BuildContext context) {
    final DownloadImageController c =
        Get.isRegistered<DownloadImageController>()
        ? Get.find<DownloadImageController>()
        : Get.put(DownloadImageController());
    return Scaffold(
      body: Container(
        alignment: Alignment.bottomRight,
        decoration: BoxDecoration(
          image: DecorationImage(image: NetworkImage(i), fit: BoxFit.cover),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(Icons.arrow_back_ios),
                  ),
                ),
                Spacer(),
                Align(
                  alignment: Alignment.bottomRight,
                  child: GestureDetector(
                    onTap: () => c.downloadImage(i),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18.0,
                          vertical: 12,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Download",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Icon(Icons.download),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
