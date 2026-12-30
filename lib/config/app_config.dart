import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  AppConfig._();
  static final String apiKey = dotenv.env['API_KEY'] ?? '';
}