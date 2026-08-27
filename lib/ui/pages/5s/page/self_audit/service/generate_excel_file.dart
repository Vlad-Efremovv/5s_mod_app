import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:intl/intl.dart';
import 'package:lean_production/network/model/audit_get_self_audits_and_passed_entity.dart';
import 'package:lean_production/ui/common/widgets/flutter_toast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' hide Column;

import '../class/exel_class.dart';

String _getRange(int column, int row) {
  String columnLetter = '';
  while (column > 0) {
    int mod = (column - 1) % 26;
    columnLetter = String.fromCharCode(65 + mod) + columnLetter;
    column = (column - mod) ~/ 26;
  }
  return "$columnLetter$row";
}

String _getMultRange(int column1, int row1, int column2, int row2) {
  return "${_getRange(column1, row1)}:${_getRange(column2, row2)}";
}

int _getWeekNumber(DateTime date) {
  DateTime firstDayOfYear = DateTime(date.year, 1, 1);
  int daysSinceFirstDay = date.difference(firstDayOfYear).inDays;
  int adjustedDays = daysSinceFirstDay + firstDayOfYear.weekday;

  return (adjustedDays / 7).floor() + 1;
}

List<Map<String, ExcelFormData>> _formatToExcelData(
  List<AuditGetSelfAuditsAndPassedEmployeeEntity> employee,
  List<AuditGetSelfAuditsAndPassedEmployeeAssignEntity> employeeAssign,
  List<AuditGetSelfAuditsAndPassedEmployeeDoneEntity> employeeDone,
  DateTime currentDate,
) {
  List<Map<String, ExcelFormData>> formData = [];

  for (AuditGetSelfAuditsAndPassedEmployeeEntity emp in employee) {
    List<int> appointed = employeeAssign
        .where((el) => el.employeeGUID == emp.employeeGUID)
        .where((el) => DateTime.parse(el.createdAt).year == currentDate.year)
        .map((el) => _getWeekNumber(DateTime.parse(el.createdAt)))
        .toList();

    List<Completed> completed = employeeDone
        .where((el) => el.employeeGUID == emp.employeeGUID)
        .where((el) => DateTime.parse(el.createdAt).year == currentDate.year)
        .map((el) => Completed(
            week: _getWeekNumber(DateTime.parse(el.createdAt)),
            result: el.resultValue))
        .toList();

    ExcelFormData excelData = ExcelFormData(
      appointed: appointed,
      completed: completed,
    );

    formData.add({emp.fullName: excelData});
  }

  return formData;
}

/// Генерация Excel отчета
Future<void> generateExcelFile({
  required List<AuditGetSelfAuditsAndPassedEmployeeEntity> employee,
  required List<AuditGetSelfAuditsAndPassedEmployeeAssignEntity> employeeAssign,
  required List<AuditGetSelfAuditsAndPassedEmployeeDoneEntity> employeeDone,
  required String userName,
  required String userDivision,
}) async {
  DateTime currentDate = DateTime.now();
  int weekNumber = _getWeekNumber(currentDate) + 4;

  //в году 52 недели + 2 столба номер и имя
  if (weekNumber > 52) weekNumber = 54;

  final int lastColumn = weekNumber < 27 ? 27 : weekNumber;

  final Workbook workbook = Workbook();
  final Worksheet sheet = workbook.worksheets[0];

  _settingList(sheet, currentDate);

  final List<Map<String, ExcelFormData>> empList =
      _formatToExcelData(employee, employeeAssign, employeeDone, currentDate);

  await _addPicture(sheet);
  _row1(
    sheet,
    sheet.getRangeByName(_getMultRange(1, 1, lastColumn, 1)),
    currentDate.year,
  );
  _row2(
    sheet.getRangeByName(_getMultRange(1, 2, 2, 2)),
    sheet.getRangeByName(_getMultRange(3, 2, 11, 2)),
    sheet.getRangeByName(_getMultRange(12, 2, 15, 2)),
    sheet.getRangeByName(_getMultRange(16, 2, 19, 2)),
    sheet.getRangeByName(_getMultRange(20, 2, 24, 2)),
    sheet.getRangeByName(_getMultRange(25, 2, 27, 2)),
    userDivision,
    userName,
    DateFormat('d.M.yyyy').format(currentDate),
  );
  _row34(
    sheet.getRangeByName(_getMultRange(1, 3, 1, 4)),
    sheet.getRangeByName(_getMultRange(2, 3, 2, 4)),
    sheet.getRangeByName(_getMultRange(3, 3, lastColumn, 3)),
    sheet,
    lastColumn,
  );
  _row5(
    sheet.getRangeByName(_getMultRange(1, 5, lastColumn, 5)),
    "РГ №",
  );
  _row6(sheet, empList);
  _row7(sheet, empList.length);

  final List<int> bytes = workbook.saveAsStream();
  workbook.dispose();

  var status = await Permission.storage.status;
  String filePath = '';
  if (!status.isGranted) {
    final android = await DeviceInfoPlugin().androidInfo;

    PermissionStatus storageStatus = android.version.sdkInt < 29
        ? await Permission.storage.request()
        : PermissionStatus.granted;

    if (storageStatus == PermissionStatus.granted) {
      final directory = await getDownloadsDirectory();
      filePath =
          '${directory!.path}/График проведения самоаудитов 5c ${DateFormat('d.M.yyyy').format(currentDate)}.xlsx';

      File(filePath)
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes);

      toastInfo(msg: "Файл успешно сформирован");
    } else if (storageStatus == PermissionStatus.denied) {
      toastInfo(msg: "Разрешение на запись в память не предоставлено");
    } else if (storageStatus == PermissionStatus.permanentlyDenied) {
      openAppSettings();
    }
  } else {
    final directory = await getDownloadsDirectory();
    filePath =
        '${directory!.path}/График проведения самоаудитов 5c ${DateFormat('d.M.yyyy').format(currentDate)}.xlsx'; // Задайте название файла

    File(filePath)
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes);

    toastInfo(msg: "Файл успешно сформирован");
  }

  if (filePath != '') {
    await Share.shareXFiles(
      [
        XFile(filePath),
      ],
      fileNameOverrides: [
        'График проведения самоаудитов 5c ${DateFormat('d.M.yyyy').format(currentDate)}.xlsx',
      ],
    );
    try {
      final fileToDelete = File(filePath);
      if (await fileToDelete.exists()) {
        await fileToDelete.delete();
      }
    } catch (e) {
      print(e);
    }
  }
}

void _settingList(Worksheet sheet, DateTime currentDate) {
  //название листа
  sheet.name = currentDate.year.toString();

  sheet.showGridlines = true;

  // разрешить формулы
  sheet.enableSheetCalculations();

  //высота столба
  sheet.getRangeByName(_getMultRange(1, 1, 1, 100)).rowHeight = 25.0;
  sheet.getRangeByName(_getRange(1, 2)).rowHeight = 50.0;

  //ширина столба
  sheet.getRangeByName(_getRange(1, 100)).columnWidth = 5.0;
  sheet.getRangeByName(_getRange(2, 1)).columnWidth = 60.0;

  // центрирование текста
  sheet.getRangeByName(_getMultRange(1, 1, 100, 100)).cellStyle.hAlign =
      HAlignType.center;
  sheet.getRangeByName(_getMultRange(1, 1, 100, 100)).cellStyle.vAlign =
      VAlignType.center;

  // размер текста
  sheet.getRangeByName(_getMultRange(1, 1, 100, 100)).cellStyle.fontSize = 14;
}

Future<void> _addPicture(Worksheet sheet) async {
  final ByteData data = await rootBundle.load('assets/icons/ksc_logo.png');

  // Декодирование и изменение размеров изображения
  img.Image? originalImage = img.decodeImage(data.buffer.asUint8List());
  img.Image resizedImage = img.copyResize(originalImage!,
      width: (3 * 28.35).toInt(), height: (1.2 * 28.35).toInt());

  List<int> resizedImageBytes = img.encodePng(resizedImage);
  Uint8List resizedImageBytesUint8 = Uint8List.fromList(resizedImageBytes);
  sheet.pictures.addStream(1, 1, resizedImageBytesUint8);
}

void _row1(Worksheet sheet, Range range, int year) async {
  range.merge();
  range.cellStyle.backColor = "#50BBB4";
  range.setText("ГРАФИК ПРОВЕДЕНИЯ САМОАУДИТОВ \"5С\" В $yearг.");
  range.cellStyle.fontColor = "#ffffff";
  range.cellStyle.fontSize = 16;
  range.cellStyle.bold = true;
}

void _row2(
    Range subdivision,
    Range district,
    Range responsible,
    Range FIO,
    Range dateOfPreparation,
    Range date,
    String districtTxt,
    String fioTxt,
    String dateTxt) {
  List<Map<String, dynamic>> rangesInfo = [
    {'range': subdivision, 'text': "Подразделение"},
    {'range': district, 'text': districtTxt},
    {'range': responsible, 'text': "Ответственный"},
    {'range': FIO, 'text': fioTxt},
    {'range': dateOfPreparation, 'text': "Дата составления:"},
    {'range': date, 'text': dateTxt},
  ];

  for (var info in rangesInfo) {
    Range range = info['range'];
    String text = info['text'];

    range.merge();
    if (range == FIO) {
      range.cellStyle.wrapText = true;
    }
    range.setText(text);
  }
}

void _row34(Range num, Range FIO, Range week, Worksheet sheet, int lastColumn) {
  List<Map<String, dynamic>> rangesInfo = [
    {'range': num, 'text': "№\nП/П"},
    {'range': FIO, 'text': "ФИО оператора"},
    {'range': week, 'text': "Неделя проведения самоаудита"},
  ];

  for (var info in rangesInfo) {
    Range range = info['range'];
    String text = info['text'];

    range.merge();
    range.setText(text);
  }

  for (int indexColumn = 3; indexColumn <= lastColumn; indexColumn++) {
    sheet.getRangeByName(_getRange(indexColumn, 4)).setNumber(indexColumn - 2);
  }
}

void _row5(Range range, String txt) {
  range.merge();
  range.cellStyle.backColor = "#50BBB4";
  range.setText(txt);
  range.cellStyle.fontColor = "#ffffff";
  range.cellStyle.fontSize = 16;
  range.cellStyle.bold = true;
}

void _row6(Worksheet sheet, List<Map<String, ExcelFormData>> empList) {
  for (int index = 0; index < empList.length; index++) {
    sheet.getRangeByName(_getRange(1, 6 + index)).setNumber(index + 1);
    sheet.getRangeByName(_getRange(2, 6 + index)).setText(
        empList[index].keys.toString().replaceAll(RegExp(r'[()]'), ''));

    for (var appointed in empList[index].values.first.appointed) {
      sheet
          .getRangeByName(_getRange(2 + appointed, 6 + index))
          .cellStyle
          .backColor = "#ff0000";
    }

    for (var completed in empList[index].values.first.completed) {
      sheet
          .getRangeByName(_getRange(2 + completed.week, 6 + index))
          .cellStyle
          .backColor = "#00ff00";

      sheet
          .getRangeByName(_getRange(2 + completed.week, 6 + index))
          .setNumber(completed.result.toDouble());
    }
  }
}

void _row7(Worksheet sheet, int empCount) async {
  sheet.getRangeByName(_getRange(1, 7 + empCount)).cellStyle.backColor =
      "#00ff00";
  sheet
      .getRangeByName(_getRange(2, 7 + empCount))
      .setText('- самоаудит оператором участка пройден');

  sheet.getRangeByName(_getRange(1, 9 + empCount)).cellStyle.backColor =
      "#ff0000";
  sheet
      .getRangeByName(_getRange(2, 9 + empCount))
      .setText('- самоаудит оператором участка НЕ пройден');

  sheet
      .getRangeByName(_getRange(2, 11 + empCount))
      .setText('Ответственный мастер участка:');
  sheet
      .getRangeByName(_getRange(3, 11 + empCount))
      .setText('________________________________________');
}
