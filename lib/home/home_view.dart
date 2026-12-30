import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../profile/profile_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Cosmos Explorer",
                    style: Theme.of(context).textTheme.headlineLarge,
                    textAlign: TextAlign.start,
                  ),
                  GestureDetector(
                      onTap: ()=> Get.to(ProfileView()),
                      child: CircleAvatar())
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
              const SizedBox(
                height: 30,
              ),
              
              Row(
                children: [
                  Text("Picture of the Day",style: Theme.of(context).textTheme.headlineMedium,)
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
