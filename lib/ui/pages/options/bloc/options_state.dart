import '../../../../network/model/user_info_entity.dart';
import '../../../../network/until/result_state.dart';

class OptionsState {
  final bool auth;
  final String role;
  final int roleId;
  final String fullName;
  final String name;
  final String snils;
  final String division;
  final String mainOrg;
  final String position;
  final String shift;
  final int level;
  final String appVersion;
  final String currentAppVersion;
  final ResultState<List<UserInfoAuditHistoryEntity>> auditHistory;

  OptionsState({
    required this.auth,
    required this.role,
    required this.roleId,
    required this.fullName,
    required this.name,
    required this.snils,
    required this.division,
    required this.mainOrg,
    required this.position,
    required this.shift,
    required this.level,
    required this.appVersion,
    required this.currentAppVersion,
    required this.auditHistory,
  });

  OptionsState copyWith({
    bool? auth,
    String? role,
    int? roleId,
    String? fullName,
    String? name,
    String? snils,
    String? division,
    String? mainOrg,
    String? position,
    String? shift,
    int? level,
    String? appVersion,
    String? currentAppVersion,
    ResultState<List<UserInfoAuditHistoryEntity>>? auditHistory,
  }) {
    return OptionsState(
      auth: auth ?? this.auth,
      role: role ?? this.role,
      roleId: roleId ?? this.roleId,
      fullName: fullName ?? this.fullName,
      name: name ?? this.name,
      snils: snils ?? this.snils,
      division: division ?? this.division,
      mainOrg: mainOrg ?? this.mainOrg,
      position: position ?? this.position,
      shift: shift ?? this.shift,
      level: level ?? this.level,
      appVersion: appVersion ?? this.appVersion,
      currentAppVersion: currentAppVersion ?? this.currentAppVersion,
      auditHistory: auditHistory ?? this.auditHistory,
    );
  }
}
