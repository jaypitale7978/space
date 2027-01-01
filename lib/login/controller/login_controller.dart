import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:galaxy/bottom/bottom.dart';
import 'package:galaxy/constants/app_storage.dart';
import 'package:galaxy/home/view/home_view.dart';
import 'package:galaxy/login/model/login_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../constants/api_service.dart';

class LoginController extends GetxController{
  final login = Rxn<LoginModel>();
  RxBool isLoading=false.obs;
  final TextEditingController t = TextEditingController();
  final TextEditingController t2 = TextEditingController();

  @override
  void onClose(){
    t.dispose();
    t2.dispose();
    super.dispose();
  }

  Future<void> fetchLogin(String username,String pass)async{
    try{
      isLoading.value=true;

      final uri = Uri.parse(ApiService.login);
      final response = await http.post(uri,headers:{
        'Content-Type': 'application/json'
      },body: jsonEncode({
        'username': username,
        'password' : pass,
      }));

      if(response.statusCode==200){
        login.value = loginModelFromJson(response.body);
        await AppStorage().save(login.value!.refreshToken!,login.value!.accessToken!);
        Get.off(()=> Bottom());
      }

    }catch(e){
      debugPrint(e.toString());
    }finally{
      isLoading.value=false;
    }
  }
}