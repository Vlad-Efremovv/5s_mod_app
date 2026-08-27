import 'dart:convert';

import 'package:lean_production/network/until/api_status.dart';

import '../model/user_get_admin_entity.dart';
import '../until/http_template.dart';
import '../constant/constant_url.dart';

class ApiClientAdmin {
  Future<ApiStatus<UserGetAdminEntity>> getAdmin() async {
    try {
      final response = await Template().getHttp(AppConstantUrl.GET_ADMIN);
      return ApiStatus.success(UserGetAdminEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<UserGetAdminEntity>> postSaveUser(
      UserGetAdminAllUsesEntity userEdit) async {
    try {
      final response = await Template().postHttp(
        AppConstantUrl.SAVE_EDIT_USER,
          jsonEncode(userEdit.toJson()),
      );
      return ApiStatus.success(UserGetAdminEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }
}
