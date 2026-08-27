import '../../../../network/model/user_get_admin_entity.dart';
import '../../../../network/until/result_state.dart';

class AdmState {
  final List<UserGetAdminAllDivisionEntity> allDivision;
  final List<UserGetAdminAllRoleEntity> allRole;
  final List<UserGetAdminAllShiftEntity> allShift;
  final ResultState<List<UserGetAdminAllUsesEntity>> allUses;
  final int selectEl;

  const AdmState({
    required this.allDivision,
    required this.allRole,
    required this.allShift,
    required this.allUses,
    required this.selectEl,
  });

  AdmState copyWith({
    List<UserGetAdminAllDivisionEntity>? allDivision,
    List<UserGetAdminAllRoleEntity>? allRole,
    List<UserGetAdminAllShiftEntity>? allShift,
    ResultState<List<UserGetAdminAllUsesEntity>>? allUses,
    int? selectEl,
  }) {
    return AdmState(
      allDivision: allDivision ?? this.allDivision,
      allRole: allRole ?? this.allRole,
      allShift: allShift ?? this.allShift,
      allUses: allUses ?? this.allUses,
      selectEl: selectEl ?? this.selectEl,
    );
  }
}
