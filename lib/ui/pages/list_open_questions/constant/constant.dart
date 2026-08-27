import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../common/values/colors.dart';

List<String> Table_Fields = [
  "Статус",
  "Тема",
  "Описание",
  "Дата создания",
  "Автор",
  "Исполнитель",
  "Комментарий",
  "Файл"
];

List<String> Create_Questions = [
  "Тема",
  "Автор",
  "Дата создания",
  "Описание",
  "Файл\n(не более 5 шт.)",
];

List<MapEntry<Color, String>> Status_ColorDescription = const [
  MapEntry(AppColors.white, "Заявка создана"),
  MapEntry(AppColors.mainKsc, "Заявка в работе"),
  MapEntry(AppColors.blueOK, "Заявка выполнена")
];

List<MapEntry<IconData, String>> Status_ToolDescription = const [
  MapEntry(Icons.edit, "Изменить"),
  MapEntry(Icons.maps_ugc_outlined, "Комментарий"),
  MapEntry(Icons.person_add, "Назначить"),
  MapEntry(Icons.check_circle_outlined, "Готово"),
  MapEntry(Icons.delete_forever_outlined, "Удалить")
];
