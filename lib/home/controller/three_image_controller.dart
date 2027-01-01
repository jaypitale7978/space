import 'package:galaxy/constants/api_service.dart';
import 'package:galaxy/home/model/three_image_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
class ThreeImageController extends GetxController{
  final threeImage = Rxn<ThreeImageModel>();
  final RxBool isLoading = false.obs;
  
  @override
  void onInit() {
    fetchThreeImage();
    super.onInit();
  }
  
  Future<void>fetchThreeImage()async{
    try{
      isLoading.value=true;
      final uri = Uri.parse(ApiService.get3Image);
      final response = await http.get(uri);
      if(response.statusCode==200){
        threeImage.value = threeImageModelFromJson(response.body);
      }
    }catch(e){
      e.toString();
    }finally{
      isLoading.value=false;
    }
  }
}