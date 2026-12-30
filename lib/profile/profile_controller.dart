import 'package:flutter/cupertino.dart';
import 'package:galaxy/constants/api_service.dart';
import 'package:galaxy/constants/app_storage.dart';
import 'package:galaxy/profile/profile_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart'as http;
class ProfileController extends GetxController{
  final loginMe = Rxn<ProfileModel>();
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    fetchProfile();
    super.onInit();
  }

  Future<void> fetchProfile()async{

    try{
      isLoading.value=true;
      final String? token = await AppStorage().getA();

      if(token==null || token.isEmpty)return;
      final uri = Uri.parse(ApiService.profile);
      final response = await http.get(uri,headers: {
        "Authorization" : token
      });
      if(response.statusCode==200){
        loginMe.value = profileModelFromJson(response.body);
      }

    }catch(e){
      debugPrint(e.toString());
    }finally{
      isLoading.value=false;
    }

  }
}