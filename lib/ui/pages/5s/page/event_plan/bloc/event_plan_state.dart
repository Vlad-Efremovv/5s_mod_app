import 'package:lean_production/network/model/audit_get_event_plan_entity.dart';
import 'package:lean_production/network/until/result_state.dart';

class EventPlanState {
  final ResultState<List<AuditGetEventPlanAssignedEntity>> assigned;
  final ResultState<List<AuditGetEventPlanPassedEntity>> passedMy;
  final ResultState<List<AuditGetEventPlanPassedEntity>> passedEmp;
  final List<String> buttonNavigateName;
  final List<String> subMenusButtonNavigateName;
  final int role;
  final int divisionId;

  EventPlanState(
      {required this.assigned,
      required this.passedMy,
      required this.passedEmp,
      required this.buttonNavigateName,
      required this.subMenusButtonNavigateName,
      required this.role,
      required this.divisionId});

  EventPlanState copyWith({
    ResultState<List<AuditGetEventPlanAssignedEntity>>? assigned,
    ResultState<List<AuditGetEventPlanPassedEntity>>? passedMy,
    ResultState<List<AuditGetEventPlanPassedEntity>>? passedEmp,
    List<String>? buttonNavigateName,
    List<String>? subMenusButtonNavigateName,
    int? role,
    int? divisionId,
  }) {
    return EventPlanState(
      assigned: assigned ?? this.assigned,
      passedMy: passedMy ?? this.passedMy,
      passedEmp: passedEmp ?? this.passedEmp,
      buttonNavigateName: buttonNavigateName ?? this.buttonNavigateName,
      subMenusButtonNavigateName:
          subMenusButtonNavigateName ?? this.subMenusButtonNavigateName,
      role: role ?? this.role,
      divisionId: divisionId ?? this.divisionId,
    );
  }
}
