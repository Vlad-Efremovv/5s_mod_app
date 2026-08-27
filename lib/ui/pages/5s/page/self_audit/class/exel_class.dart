class ExcelFormData {
  List<int> appointed;
  List<Completed> completed;

  ExcelFormData({required this.appointed, required this.completed});
}

class Completed {
  int week;
  int result;

  Completed({required this.week, required this.result});
}
