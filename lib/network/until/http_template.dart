import 'package:dio/dio.dart';

import '../../global.dart';
import '../constant/constant_url.dart';

class Template {
  get header async {
    return {
      "Authorization":
          "Bearer ${await Global.secureStorageService.readSecureAccessToken()}",
    };
  }

  // setAuthorizationToken(HttpClientRequest request) async {
  //   request.headers.contentType = ContentType.json;
  //   request.headers.set("Authorization",
  //       "Bearer ${await Global.secureStorageService.readSecureAccessToken()}");
  //   request.headers.add('Access-Control-Allow-Origin', '*');
  //   request.headers
  //       .add('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE');
  //   request.headers.add('Access-Control-Allow-Headers',
  //       'Origin, Content-Type, Accept, Authorization');
  // }

  Future<Map<String, dynamic>> getHttp(String url,
      {ResponseType? responseType}) async {
    Dio dio = Dio();
    try {
      Response response = await dio.get(url,
          options: Options(
            headers: await header,
            responseType: responseType ?? ResponseType.json,
          )); //.timeout(const Duration(seconds: 15));

      return response.data;
    } catch (e) {
      print(e);
      try {
        await newToken();
      } catch (authE) {
        throw 401;
      }
      try {
        Response response = await dio.get(url,
            options: Options(
                headers:
                    await header)); //.timeout(const Duration(seconds: 15));

        return response.data;
      } catch (e) {
        rethrow;
      }
    }
  }

  Future<Map<String, dynamic>> postHttp(String url, dynamic body,
      {bool skippingBug = true}) async {
    Dio dio = Dio();
    Response response;
    try {
      response = await dio.post(
        url,
        data: body,
        options: Options(headers: await header),
      ); //.timeout(const Duration(seconds: 15));

      return response.data;
    } catch (e) {
      print(e);
      await newToken();
      if (skippingBug) {
        try {
          response = await dio.post(
            url,
            data: body,
            options: Options(headers: await header),
          ); //.timeout(const Duration(seconds: 15));

          return response.data;
        } catch (e) {
          rethrow;
        }
      }

      throw "";
    }
  }

  Future<Map<String, dynamic>> delHttp(
      String url, Map<String, dynamic>? body) async {
    Dio dio = Dio();
    try {
      Response response = await dio.delete(url,
          data: body,
          options: Options(
              headers: await header)); //.timeout(const Duration(seconds: 15));

      return response.data;
    } catch (e) {
      print(e);
      await newToken();

      try {
        Response response = await dio.delete(url,
            data: body,
            options: Options(
                headers:
                    await header)); //.timeout(const Duration(seconds: 15));

        return response.data;
      } catch (e) {
        rethrow;
      }
    }
  }
}

Future<void> newToken() async {
  try {
    Dio dio = Dio();
    var refreshToken =
        await Global.secureStorageService.readSecureData("refreshToken");

    Response response = await dio.post(
      AppConstantUrl.NEW_TOKEN,
      options: Options(headers: {"Authorization": "Bearer $refreshToken"}),
    );

    var data = response.data;

    print(data['GUID']);
    print(data['accessToken']);
    print(data['refreshToken']);

    Global.secureStorageService.writeSecureData('GUID', data['GUID']);
    Global.secureStorageService
        .writeSecureToken(data['accessToken'], data['refreshToken']);
    return;
  } catch (_) {
    rethrow;
  }
}