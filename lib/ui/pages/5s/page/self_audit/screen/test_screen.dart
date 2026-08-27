import 'package:flutter/material.dart';
import 'package:lean_production/main.dart';
import 'package:lean_production/ui/common/routes/names.dart';
import 'package:lean_production/ui/common/widgets/card.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/widget/local_navigation_bar.dart';

import '../bloc/selfaudit_state.dart';

class SelfAuditScreen extends StatefulWidget {
  final SelfAuditState state;

  /// мои назначенные само
  const SelfAuditScreen({super.key, required this.state});

  @override
  _SelfAuditScreenState createState() => _SelfAuditScreenState();
}

class _SelfAuditScreenState extends State<SelfAuditScreen> {
  int typePool = 0;

  void updateTypePool(int value) {
    setState(() {
      typePool = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Навигация если есть назначенные и постоянные
        if (widget.state.assignedSelfAudit.isNotEmpty &&
            widget.state.buttonNavigateName.length > 2)
          buildLocalNavigationBar(
              typePool, 'Назначенные', 'Постоянные', updateTypePool),

        if (widget.state.assignedSelfAudit.isNotEmpty && typePool == 0 ||
            widget.state.buttonNavigateName.length < 2)
          ...List.generate(
            widget.state.assignedSelfAudit.length,
            (index) => AuditCard(
                name: widget.state.assignedSelfAudit[index].testName,
                userName: widget.state.assignedSelfAudit[index].userName,
                level: widget.state.assignedSelfAudit[index].testLevel,
                time: null,
                onPressed: () {
                  navigatorKey.currentState
                      ?.pushNamed(AppRoutes.S_POOL, arguments: {
                    "testId": widget.state.assignedSelfAudit[index].id,
                    "type": 1,
                    "save": true,
                    "testLevel":
                        widget.state.assignedSelfAudit[index].testLevel,
                    "divisionId": widget.state.divisionId,

                  });
                }),
          ),

        // Постоянные
        if (widget.state.buttonNavigateName.length > 2 && typePool == 1 ||
            widget.state.assignedSelfAudit.isEmpty)
          ...List.generate(
            widget.state.masterSelfAudit.length,
            (index) => AuditCard(
              name: widget.state.masterSelfAudit[index].testName,
              level: widget.state.masterSelfAudit[index].testLevel,
              time: null,
              onPressed: () {
                navigatorKey.currentState?.pushNamed(
                  AppRoutes.S_POOL,
                  arguments: {
                    "type": 1,
                    "save": true,
                    "testLevel": widget.state.masterSelfAudit[index].testLevel,
                    "divisionId": widget.state.divisionId,
                  },
                );
              },
            ),
          ),
      ],
    );
  }
}
