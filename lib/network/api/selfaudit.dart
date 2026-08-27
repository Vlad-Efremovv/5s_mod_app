import 'package:lean_production/network/model/standart_response_entity.dart';
import 'package:lean_production/network/until/api_status.dart';

import '../constant/constant_url.dart';
import '../model/audit_get_self_audits_and_passed_entity.dart';
import '../until/http_template.dart';

class ApiClientSelfAudit {
  ///получить самоаудиты + все вопросы к ним /employee/getEmployeeSelfAudit (2 мастер\1 оператор)
  Future<ApiStatus<AuditGetSelfAuditsAndPassedEntity>> getSelfAudit() async {
    try {
      final response = await Template().getHttp(AppConstantUrl.GET_SELF_AUDIT);
      return ApiStatus.success(
          AuditGetSelfAuditsAndPassedEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<StandartResponseEntity>> postToggleAssign(
      Map<String, dynamic> data) async {
    try {
      final response =
          await Template().postHttp(AppConstantUrl.TEST_ASSIGN_TOGGLE, data);
      return ApiStatus.success(StandartResponseEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }
}
