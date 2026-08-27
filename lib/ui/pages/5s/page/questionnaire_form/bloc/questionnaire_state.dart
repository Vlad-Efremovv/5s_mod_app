import 'package:lean_production/network/until/result_state.dart';

import '../../../../../../network/model/audit_get_test_entity.dart';

class QuestionnaireState {
  final int type;
  final bool save;
  final int testLevel;
  final int testId;
  final String testGUID;
  final int divisionId;
  final ResultState<List<AuditGetTestTestEntity>> test;
  final bool oldTest;

  const QuestionnaireState({
    required this.type,
    required this.save,
    required this.testLevel,
    required this.testId,
    required this.testGUID,
    required this.divisionId,
    required this.test,
    required this.oldTest,
  });

  QuestionnaireState copyWith({
    int? type,
    bool? save,
    int? testLevel,
    int? testId,
    String? testGUID,
    int? divisionId,
    String? popPage,
    ResultState<List<AuditGetTestTestEntity>>? test,
    bool? oldTest,
  }) {
    return QuestionnaireState(
      type: type ?? this.type,
      save: save ?? this.save,
      testLevel: testLevel ?? this.testLevel,
      testId: testId ?? this.testId,
      testGUID: testGUID ?? this.testGUID,
      divisionId: divisionId ?? this.divisionId,
      test: test ?? this.test,
      oldTest: oldTest ?? this.oldTest,
    );
  }
}
