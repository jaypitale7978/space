import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AppStorage {

  final storage = FlutterSecureStorage();

  Future<void> save(String r,String a)async{
   await storage.write(key: "r", value: r);
   await storage.write(key: 'a', value: a);
  }
  Future <String?> getR()async {
   return await storage.read(key: "r");
  }
  Future<String?> getA()async{
    return await storage.read(key: "a");
  }
}