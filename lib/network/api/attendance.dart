import 'dart:convert';

import 'package:lean_production/network/model/attendance_get_all_entity.dart';
import 'package:lean_production/network/until/api_status.dart';

import '../constant/constant_url.dart';
import '../until/http_template.dart';

class ApiClientAttendance {
  Future<ApiStatus<AttendanceGetAllEntity>> getAttendance(int month) async {
    final url = "${AppConstantUrl.GET_ATTENDANCE}$month";

    try {
      final response = await Template().getHttp(url);
      return ApiStatus.success(AttendanceGetAllEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<AttendanceGetAllEntity>> postCreateEntry(
    List<AttendanceGetAllAllAttendanceAttendanceEntity> dto,
  ) async {
    try {
      final response = await Template()
          .postHttp(AppConstantUrl.CREATE_ENTRY, jsonEncode(dto));
      return ApiStatus.success(AttendanceGetAllEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }
}
