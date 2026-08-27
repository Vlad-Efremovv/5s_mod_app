import 'package:lean_production/network/until/result_state.dart';

import '../../../../../../network/model/audit_get_self_audits_and_passed_entity.dart';

class SelfAuditState {
  final ResultState mainStateLoading;
  final List<AuditGetSelfAuditsAndPassedMasterSelfAuditEntity> masterSelfAudit;
  final List<AuditGetSelfAuditsAndPassedAssignedSelfAuditEntity>
      assignedSelfAudit;
  final List<AuditGetSelfAuditsAndPassedPassedSelfAuditEntity> passedSelfAudit;
  final List<AuditGetSelfAuditsAndPassedAllSelfAuditEntity> allSelfAudit;
  final List<AuditGetSelfAuditsAndPassedEmployeeEntity> employee;
  final List<AuditGetSelfAuditsAndPassedEmployeeAssignEntity> employeeAssign;
  final List<AuditGetSelfAuditsAndPassedEmployeeDoneEntity> employeeDone;

  final List<String> buttonNavigateName;
  final int roleId;
  final int divisionId;

  SelfAuditState({
    required this.mainStateLoading,
    required this.assignedSelfAudit,
    required this.passedSelfAudit,
    required this.allSelfAudit,
    required this.employee,
    required this.employeeAssign,
    required this.employeeDone,
    required this.masterSelfAudit,
    required this.buttonNavigateName,
    required this.roleId,
    required this.divisionId,
  });

  SelfAuditState copyWith({
    ResultState? mainStateLoading,
    List<AuditGetSelfAuditsAndPassedMasterSelfAuditEntity>? masterSelfAudit,
    List<AuditGetSelfAuditsAndPassedAssignedSelfAuditEntity>? assignedSelfAudit,
    List<AuditGetSelfAuditsAndPassedPassedSelfAuditEntity>? passedSelfAudit,
    List<AuditGetSelfAuditsAndPassedAllSelfAuditEntity>? allSelfAudit,
    List<AuditGetSelfAuditsAndPassedEmployeeEntity>? employee,
    List<AuditGetSelfAuditsAndPassedEmployeeAssignEntity>? employeeAssign,
    List<AuditGetSelfAuditsAndPassedEmployeeDoneEntity>? employeeDone,
    List<String>? buttonNavigateName,
    int? roleId,
    int? divisionId,
  }) {
    return SelfAuditState(
      mainStateLoading: mainStateLoading ?? this.mainStateLoading,
      assignedSelfAudit: assignedSelfAudit ?? this.assignedSelfAudit,
      passedSelfAudit: passedSelfAudit ?? this.passedSelfAudit,
      allSelfAudit: allSelfAudit ?? this.allSelfAudit,
      employee: employee ?? this.employee,
      employeeAssign: employeeAssign ?? this.employeeAssign,
      employeeDone: employeeDone ?? this.employeeDone,
      masterSelfAudit: masterSelfAudit ?? this.masterSelfAudit,
      buttonNavigateName: buttonNavigateName ?? this.buttonNavigateName,
      roleId: roleId ?? this.roleId,
      divisionId: divisionId ?? this.divisionId,
    );
  }
}
