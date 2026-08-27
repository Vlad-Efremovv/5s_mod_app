import 'package:lean_production/network/until/result_state.dart';

class S_State {
  final ResultState<int> roleId;

  const S_State({
    required this.roleId,
  });

  S_State copyWith({ResultState<int>? roleId}) {
    return S_State(roleId: roleId ?? this.roleId);
  }
}
