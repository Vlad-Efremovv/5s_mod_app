import 'package:lean_production/network/constant/constant_url.dart';
import 'package:lean_production/network/until/api_status.dart';
import 'package:lean_production/network/until/http_template.dart';

import '../model/support_my_report_entity.dart';

class ApiClientSupport {
  /// Отправка мобильного сообщения
  Future<ApiStatus<SupportMyReportEntity>> getSupport() async {
    try {
      final response = await Template().getHttp(AppConstantUrl.GET_MY_REPORT);
      return ApiStatus.success(SupportMyReportEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  postGeneral(String reportTxt) async {
    try {
      final response = await Template().postHttp(
        AppConstantUrl.POST_REPORT,
        {'comment': reportTxt},
      );
      return ApiStatus.success(SupportMyReportEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  postPhone(Map<String, String> map) async {
    try {
      final response = await Template().postHttp(
        AppConstantUrl.POST_PHONE_REPORT,
        map,
      );
      return ApiStatus.success(response.toString());
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }
}
