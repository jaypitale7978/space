import 'package:galaxy/config/app_config.dart';
import 'package:galaxy/constants/api_service.dart';
import 'package:galaxy/home/model/image_of_the_day_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ImageOfTheDayController extends GetxController{
final RxList<ImageOfTheDayModel> imageData = <ImageOfTheDayModel>[].obs;
final RxBool isLoading = false.obs;

@override
  void onInit() {
  fetchImageOfTheDay();
    super.onInit();
  }

Future<void> fetchImageOfTheDay()async{
  try{
    isLoading.value=true;
    
    final uri = Uri.parse(ApiService.imageOfTheDay);
    final response = await http.get(uri.replace(queryParameters: {
      "api_key": AppConfig.apiKey
    }));
    if(response.statusCode ==200){
      imageData.value = imageOfTheDayModelFromJson(response.body);
    }
    
  }catch(e){
    e.toString();
  }
  finally{
    isLoading.value=false;
  }
}

Future<void> saveLocally()async{

}
}