import 'dart:convert';

import 'package:lean_production/network/model/audit_get_event_plan_entity.dart';
import 'package:lean_production/network/model/standart_response_entity.dart';
import 'package:lean_production/network/until/api_status.dart';

import '../constant/constant_url.dart';
import '../until/http_template.dart';

class ApiClientEventPlan {
  Future<ApiStatus<AuditGetEventPlanEntity>> getEventPlan() async {
    try {
      final response = await Template().getHttp(AppConstantUrl.GET_EVENT_PLAN);
      return ApiStatus.success(AuditGetEventPlanEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<StandartResponseEntity>> generateEventPlan(
    Map<String, Object> data,
  ) async {
    try {
      final response = await Template().postHttp(
        AppConstantUrl.POST_GENERATE_EVENT_PLAN,
        jsonEncode(data),
      );
      return ApiStatus.success(StandartResponseEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }
}
