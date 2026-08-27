import 'package:intl/intl.dart';

/// красивое форматирование даты
String getDateFormat(String data) {
  DateTime dateTime = DateTime.parse(data);
  return DateFormat('dd.MM.yyyy').format(dateTime);
}
