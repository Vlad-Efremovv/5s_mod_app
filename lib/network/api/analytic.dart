import 'package:lean_production/network/until/api_status.dart';

import '../model/analytics_get_analytics_entity.dart';
import '../model/get_indicator_entity.dart';
import '../constant/constant_url.dart';
import '../until/http_template.dart';

class ApiClientAnalytic {
  Future<ApiStatus<GetIndicatorEntity>> getIndicator() async {
    try {
      final response = await Template().getHttp(AppConstantUrl.GET_INDICATOR);
      return ApiStatus.success(GetIndicatorEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<AnalyticsGetAnalyticsEntity>> getAnalytic() async {
    try {
      final response = await Template().getHttp(AppConstantUrl.GET_ANALYTICS);
      return ApiStatus.success(AnalyticsGetAnalyticsEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }
}
