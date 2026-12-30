import 'package:flutter/material.dart';
import 'package:galaxy/constants/AppColors.dart';
import 'package:galaxy/profile/profile_controller.dart';
import 'package:get/get.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController c = Get.find<ProfileController>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile",style: Theme.of(context).textTheme.headlineSmall,),
      ),
      body: Obx(() {
        if (c.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        final data = c.loginMe.value;
        final image = c.loginMe.value?.image;
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          (image == null || image.isEmpty)
                              ? Center(
                                  child: CircleAvatar(
                                    child: Icon(Icons.account_circle_outlined),
                                  ),
                                )
                              : Center(
                                  child: CircleAvatar(
                                    radius: 50,
                                    child: Image.network(image),
                                  ),
                                ),
            
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${data?.firstName ?? ''} "
                                  "${data?.lastName ?? ""}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineLarge,
                                ),
                                Text(
                                  "@${data?.username ?? ''}",
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                Row(
                                  children: [
                                    // Icon(Icons.circle_outlined),
                                    Text(
                                      data?.role ?? '',
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
            
                CardText(
                  t: "Contact",
                  i: Icon(Icons.mail, color: Colors.white),
                  t2: data?.email ?? "",
                  i2: Icon(Icons.mail, size: 20),
                  t3: data?.phone ?? "",
                  i3: Icon(Icons.call, size: 20),
                ),
            
                CardText(
                  t: "Address",
                  i: Icon(Icons.location_on, color: Colors.white),
                  t2: "${data?.address?.city ?? ""},${data?.address?.country ?? ''}",
                  t3: "${data?.address?.address ?? ""},${data?.address?.postalCode ?? ""}",
                ),
            
                CardText(
                  t: "Company",
                  i: Icon(Icons.apartment, color: Colors.white),
                  t2: data?.company?.name ?? "",
                  i3: Icon(Icons.work_outline_sharp),
                  t3: data?.company?.title ?? "",
                  i4: Icon(Icons.school),
                  t4: data?.company?.department,
                ),
            
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 5),
                  child: Container(
                    height: MediaQuery.sizeOf(context).height / 3.25,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 8,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                child: Icon(Icons.account_circle_outlined),
                              ),
                              SizedBox(width: 14),
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  "Personal Details",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              SmallContainer(
                                i1: Icon(
                                  Icons.calendar_month_outlined,
                                  color: AppColors.accent,
                                ),
                                t1: '${c.loginMe.value?.age ?? ''}',
                                t2: 'Age',
                              ),
                              SmallContainer(
                                i1: c.loginMe.value?.gender == 'male'
                                    ? Icon(Icons.male, color: AppColors.accent)
                                    : Icon(Icons.female, color: AppColors.accent),
                                t1: '${c.loginMe.value?.age ?? ''}',
                                t2: 'Gender',
                              ),
                              SmallContainer(
                                i1: Icon(
                                  Icons.bloodtype_outlined,
                                  color: AppColors.accent,
                                ),
                                t1: c.loginMe.value?.bloodGroup ?? '',
                                t2: 'Blood Group',
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              SmallContainer(
                                i1: Icon(
                                  Icons.height_outlined,
                                  color: AppColors.accent,
                                ),
                                t1: '${c.loginMe.value?.height ?? ''}',
                                t2: 'Height',
                              ),
                              SmallContainer(
                                i1: Icon(
                                  Icons.monitor_weight_outlined,
                                  color: AppColors.accent,
                                ),
                                t1: '${c.loginMe.value?.weight ?? ''}',
                                t2: 'Weight',
                              ),
                              SmallContainer(
                                i1: Icon(
                                  Icons.remove_red_eye_outlined,
                                  color: AppColors.accent,
                                ),
                                t1: c.loginMe.value?.eyeColor ?? '',
                                t2: 'Eye Color',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class CardText extends StatelessWidget {
  String t;
  Icon? i;
  String t2;
  Icon? i2;
  String t3;
  Icon? i3;
  Icon? i4;
  String? t4;
  CardText({
    required this.t,
    required this.i,
    required this.t2,
    this.i2,
    required this.t3,
    this.i3,
    this.i4,
    this.t4,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(backgroundColor: AppColors.primary, child: i),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t, style: Theme.of(context).textTheme.titleLarge),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          ?i2,
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              t2,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          ?i3,
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              t3,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      if (t4 != null)
                        Row(
                          children: [
                            ?i4,
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                t4!,
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SmallContainer extends StatelessWidget {
  Icon? i1;
  String? t1;
  String? t2;
  SmallContainer({
    required this.i1,
    required this.t1,
    required this.t2,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14.0),
      child: Row(
        children: [
          Container(
            height: MediaQuery.sizeOf(context).height / 11,
            width: MediaQuery.sizeOf(context).width / 4.5,
            decoration: BoxDecoration(
              border: BoxBorder.all(color: Colors.white),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6.0),
              child: Column(
                children: [
                  ?i1,
                  Text(t1!, style: Theme.of(context).textTheme.titleSmall),
                  Text(t2!, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
