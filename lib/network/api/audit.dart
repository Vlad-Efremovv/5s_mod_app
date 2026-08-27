import 'package:lean_production/network/until/api_status.dart';

import '../constant/constant_url.dart';
import '../model/audit_get_audits_and_passed_entity.dart';
import '../until/http_template.dart';

class ApiClientAudit {
  Future<ApiStatus<AuditGetAuditsAndPassedEntity>> getAuditsAndPassed() async {
    try {
      final response =
          await Template().getHttp(AppConstantUrl.GET_AUDIT_PASSED_SCHEDULED);
      return ApiStatus.success(AuditGetAuditsAndPassedEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }
}
