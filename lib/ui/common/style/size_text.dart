import '../../../global.dart';

/// размер текста для планшета
getTextSize(double originalSize) {
  if (Global.storageService.getStringByKey("typeDevice") == "Table") {
    return originalSize * 1.50;
  } else {
    return originalSize;
  }
}
