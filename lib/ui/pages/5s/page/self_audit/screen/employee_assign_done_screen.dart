import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:lean_production/ui/common/widgets/card.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/bloc/selfaudit_cubit.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/bloc/selfaudit_state.dart';
import 'package:lean_production/ui/pages/5s/common/class/assignment_remove.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/widget/local_navigation_bar.dart';

class EmployeeAssignmentsDoneScreen extends StatefulWidget {
  final SelfAuditState state;
  final Function actionPane;

  /// результаты подчиненных (+ Удаление)
  const EmployeeAssignmentsDoneScreen({
    super.key,
    required this.state,
    required this.actionPane,
  });

  @override
  State<EmployeeAssignmentsDoneScreen> createState() =>
      _EmployeeAssignmentsDoneScreenState();
}

class _EmployeeAssignmentsDoneScreenState
    extends State<EmployeeAssignmentsDoneScreen> {
  int typeEmpPool = 0;

  void updateTypePool(int value) {
    setState(() {
      typeEmpPool = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buildLocalNavigationBar(
          typeEmpPool,
          'Назначено',
          'Пройдено',
          updateTypePool,
        ),

        if (typeEmpPool == 0) ...{
          _buildAssignedEmployees(context),
        } else if (typeEmpPool == 1) ...{
          _buildPassedEmployees(context),
        },
      ],
    );
  }

  Widget _buildAssignedEmployees(BuildContext context) {
    if (widget.state.employeeAssign.isNotEmpty) {
      return Column(
        children: List.generate(
          widget.state.employeeAssign.length,
          (index) => AssignedCard(
            employeeName: widget.state.employeeAssign[index].employeeName,
            testName: widget.state.employeeAssign[index].testName,
            testLevel: widget.state.employeeAssign[index].testLevel,
            time: widget.state.employeeAssign[index].createdAt,
            onPressed: () {
              // Удаление назначения
              context.read<SelfAuditCubit>().assignRemoveTest([
                AssignmentRemoveClass(
                  testId: widget.state.employeeAssign[index].id.toString(),
                )
              ]);
            },
          ),
        ),
      );
    } else {
      return Center(child: Text("Нет назначенных сотрудников."));
    }
  }

  Widget _buildPassedEmployees(BuildContext context) {
    if (widget.state.employeeDone.isNotEmpty) {
      return Column(
        children: List.generate(
          widget.state.employeeDone.length,
          (index) => Slidable(
            endActionPane: widget.state.roleId != 1
                ? widget.actionPane(
                    widget.state, context, widget.state.employeeDone, index)
                : null,
            child: PassedCard(
              name: widget.state.employeeDone[index].testName,
              level: widget.state.employeeDone[index].testLevel,
              createdAt: widget.state.employeeDone[index].createdAt,
              resultValue: widget.state.employeeDone[index].resultValue,
              resultDetails: widget.state.employeeDone[index].resultDetails,
              userName: widget.state.employeeDone[index].userName,
            ),
          ),
        ),
      );
    } else {
      return Center(child: Text("Нет завершенных тестов."));
    }
  }
}
