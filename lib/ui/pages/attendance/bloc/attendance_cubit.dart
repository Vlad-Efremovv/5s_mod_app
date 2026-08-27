import 'package:flutter/src/widgets/editable_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/network/model/attendance_get_all_entity.dart';

import '../../../../network/api/attendance.dart';
import '../../../../network/until/result_state.dart';
import '../constant/constant.dart';
import 'attendance_state.dart';

class AttendanceCubit extends Cubit<AttendanceState> {
  AttendanceCubit()
      : super(AttendanceState(
          allAttendance: const ResultState.idle(),
          division: 0,
          selectedDay: DateTime.now(),
        ));

  loadData({int? month}) async {
    if (month == null) {
      emit(state.copyWith(
        allAttendance: const ResultState.loading(),
        selectedDay: DateTime.now(),
      ));
    }

    final result = await ApiClientAttendance()
        .getAttendance(month ?? state.selectedDay.month);

    result.when(
        success: (data) => emit(state.copyWith(
            allAttendance: ResultState.data(data.allAttendance ?? []))),
        fail: (error) =>
            emit(state.copyWith(allAttendance: ResultState.error(error))));
  }

  updateDivision(int division) => emit(state.copyWith(division: division));

  selectedDay(DateTime selectedDay) =>
      emit(state.copyWith(selectedDay: selectedDay));

  saveData(
    List<TextEditingController> controllers,
    List<AttendanceGetAllAllAttendanceMembersEntity> member,
    List<AttendanceGetAllAllAttendanceAttendanceEntity> sortList,
  ) async {
    emit(state.copyWith(allAttendance: const ResultState.loading()));

    List<AttendanceGetAllAllAttendanceAttendanceEntity> attendance =
        List.generate(member.length, (index) {
      MapEntry reason = LIST_REASON.entries.firstWhere(
        (entry) => entry.key == controllers[index].text,
        orElse: () => MapEntry('', 0),
      );

      return AttendanceGetAllAllAttendanceAttendanceEntity(
        id: sortList.isNotEmpty &&
                sortList.any((el) => el.userGUID == member[index].GUID)
            ? sortList
                .where((el) => el.userGUID == member[index].GUID)
                .toList()
                .first
                .id
            : 0,
        day: state.selectedDay.toString(),
        time: reason.key != ''
            ? reason.value
            : int.tryParse(controllers[index].text) ?? 0,
        userGUID: member[index].GUID,
        fullName: member[index].fullName,
        userName: member[index].userName,
      );
    });

    final result = await ApiClientAttendance().postCreateEntry(attendance);

    result.when(
        success: (data) => emit(state.copyWith(
            allAttendance: ResultState.data(data.allAttendance ?? []))),
        fail: (error) =>
            emit(state.copyWith(allAttendance: ResultState.error(error))));
  }
}
