import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CacheHelper
{
  static const storage = FlutterSecureStorage();
  static Future<void> saveToken({required String token}) async
  {
    await storage.write(key: 'accessToken', value: token);
  }
}