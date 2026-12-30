import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:galaxy/Bindings/all_bindings.dart';
import 'package:galaxy/constants/app_theme.dart';
import 'package:galaxy/splash_screen/splash_view.dart';
import 'package:get/get.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: AllBindings(),
      title: 'Flutter Demo',
      theme: AppTheme.darkTheme,

      debugShowCheckedModeBanner: false,
      home: SplashView()
    );
  }
}

