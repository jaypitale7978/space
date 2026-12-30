import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:galaxy/constants/api_service.dart';
import 'package:galaxy/constants/app_storage.dart';
import 'package:galaxy/login/model/login_refresh_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart'as http;

class LoginRefreshController extends GetxController{
final loginRefresh = Rxn<LoginRefreshModel>();
RxBool isLoading=false.obs;

Future<bool>fetchRefresh()async{
  try{
    isLoading.value = true;
    final String ?token = await AppStorage().getR();

    if(token ==null || token.isEmpty) return false;

    final uri = Uri.parse(ApiService.refreshLogin);
    final response = await http.post(uri,headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },body: jsonEncode({
      'refreshToken':token
    }));
    if(response.statusCode ==200){
      loginRefresh.value = loginRefreshModelFromJson(response.body);
      await AppStorage().save(
        loginRefresh.value!.refreshToken!,
            loginRefresh.value!.accessToken!
      );
      return true;
    }else{
      return false;
    }

  }catch(e){
    debugPrint(e.toString());
    return false;
  }finally{
    isLoading.value=false;
  }
}
}