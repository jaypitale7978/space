import 'package:flutter/material.dart';
import 'package:galaxy/constants/AppColors.dart';
import 'package:get/get.dart';

class ImageOfTheDayDetailView extends StatelessWidget {
  final String i;
  final String t;
  final String t2;
  const ImageOfTheDayDetailView({super.key, required this.i, required this.t, required this.t2});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: MediaQuery.sizeOf(context).height * 0.5,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(i),
                    fit: BoxFit.fill,
                  ),
                ),
                alignment: Alignment.topLeft,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: CircleAvatar(
                            backgroundColor: AppColors.glassBackground,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Icon(Icons.arrow_back_ios),
                            ),
                          ),
                        ),
                        CircleAvatar(
                          backgroundColor: AppColors.glassBackground,
                          child: Icon(Icons.favorite_outline),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 13.0),
                child: Row(
                  children:[Text(t,style: Theme.of(context)
                    .textTheme
                    .displayMedium,)] ),
              ),
              const SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 13.0),
                // TODO: implement regex
                child: Text(t2,style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15
                ),),
              )
            ],
          ),
        ),
      ),
    );
  }
}
