import 'package:get/get.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:http/http.dart'as http;

class DownloadImageController extends GetxController{
  final RxBool isLoading =false.obs;

   downloadImage(String i)async{
    try{
      isLoading.value=true;
      final uri = Uri.parse(i);
      final response = await http.get(uri);
      if(response.statusCode==200){
      final imageBytes= response.bodyBytes;
      await ImageGallerySaverPlus.saveImage(
        imageBytes,
        quality: 100
      );
      Get.snackbar("Success", "Image Download Successfully");
      }else{
        Get.snackbar("Error", "Failed To Download");
      }
    }
    catch(e){
      e.toString();
    }finally{
      isLoading.value=false;
    }
  }
}