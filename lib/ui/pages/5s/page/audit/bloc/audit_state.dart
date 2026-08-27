import '../../../../../../network/model/audit_get_audits_and_passed_entity.dart';
import '../../../../../../network/until/result_state.dart';

class AuditState {
  final ResultState<List<AuditGetAuditsAndPassedAllAuditEntity>> allAudit;
  final ResultState<List<AuditGetAuditsAndPassedPassedAuditEntity>> passedAudit;
  final List<AuditGetAuditsAndPassedAllDivisionEntity> allDivision;
  final ResultState<List<AuditGetAuditsAndPassedEmployeeEntity>> employee;

  final List<String> buttonNavigateName;
  final int role;
  final int divisionId;

  AuditState({
    required this.allAudit,
    required this.passedAudit,
    required this.allDivision,
    required this.employee,
    required this.buttonNavigateName,
    required this.role,
    required this.divisionId,
  });

  AuditState copyWith({
    ResultState<List<AuditGetAuditsAndPassedAllAuditEntity>>? allAudit,
    ResultState<List<AuditGetAuditsAndPassedPassedAuditEntity>>? passedAudit,
    List<AuditGetAuditsAndPassedAllDivisionEntity>? allDivision,
    ResultState<List<AuditGetAuditsAndPassedEmployeeEntity>>? employee,
    List<String>? buttonNavigateName,
    int? role,
    int? divisionId,
  }) {
    return AuditState(
      allAudit: allAudit ?? this.allAudit,
      passedAudit: passedAudit ?? this.passedAudit,
      allDivision: allDivision ?? this.allDivision,
      employee: employee ?? this.employee,
      buttonNavigateName: buttonNavigateName ?? this.buttonNavigateName,
      role: role ?? this.role,
      divisionId: divisionId ?? this.divisionId,
    );
  }
}
