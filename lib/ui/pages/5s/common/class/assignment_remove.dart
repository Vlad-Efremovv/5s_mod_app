class AssignmentRemoveClass {
  final String testId;
  final String createdAt;
  final String openAt;
  final String testGUID;
  final String employeeGUID;

  const AssignmentRemoveClass({
    required this.testId,
    this.createdAt = '',
    this.openAt = '',
    this.testGUID = '',
    this.employeeGUID = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'testId': testId,
      'createdAt': createdAt,
      'openAt': openAt,
      'testGUID': testGUID,
      'employeeGUID': employeeGUID,
    };
  }
}
