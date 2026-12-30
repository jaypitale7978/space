import 'package:get/get.dart';

class BottomController extends GetxController{
  RxInt current = 0.obs;
  void change(int c){
    current.value=c;
  }
}