import 'package:flutter/cupertino.dart';
import 'package:lean_production/ui/common/service/storage_service.dart';

class Global {
  static late StorageService storageService;
  static late SecureStorageService secureStorageService;

  static Future init() async {
    WidgetsFlutterBinding.ensureInitialized();

    storageService = await StorageService().init();
    secureStorageService = SecureStorageService().init();
  }
}
