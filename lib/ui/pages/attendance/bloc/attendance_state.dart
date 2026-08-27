import 'package:lean_production/network/model/attendance_get_all_entity.dart';
import 'package:lean_production/network/until/result_state.dart';

class AttendanceState {
  final ResultState<List<AttendanceGetAllAllAttendanceEntity>> allAttendance;
  final int division;
  final DateTime selectedDay;

  const AttendanceState({
    required this.allAttendance,
    required this.division,
    required this.selectedDay,
  });

  AttendanceState copyWith({
    ResultState<List<AttendanceGetAllAllAttendanceEntity>>? allAttendance,
    int? division,
    DateTime? selectedDay,
  }) {
    return AttendanceState(
      allAttendance: allAttendance ?? this.allAttendance,
      division: division ?? this.division,
      selectedDay: selectedDay ?? this.selectedDay,
    );
  }
}
