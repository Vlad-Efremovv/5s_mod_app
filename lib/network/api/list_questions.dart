import 'dart:io';

import 'package:dio/dio.dart';
import 'package:lean_production/network/until/api_status.dart';

import '../constant/constant_url.dart';
import '../model/listquestions_download_entity.dart';
import '../model/listquestions_get_all_entity.dart';
import '../until/http_template.dart';

class ApiClientListQuestions {
  Future<ApiStatus<ListquestionsGetAllEntity>> getListQuestions() async {
    try {
      final response =
          await Template().getHttp(AppConstantUrl.GET_LIST_QUESTIONS);
      return ApiStatus.success(ListquestionsGetAllEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<ListquestionsGetAllEntity>> createListQuestions(
    String GUID,
    List<File> selectFiles,
    String subject,
    String proposal, {
    String? comment,
  }) async {
    try {
      var formData = FormData();

      List<MultipartFile> multiFiles = [];
      for (var file in selectFiles) {
        multiFiles
            .add(await MultipartFile.fromFile(file.path, filename: file.path));
      }

      formData.files.addAll(
          [for (var fileEntry in multiFiles) MapEntry('files', fileEntry)]);
      formData.fields.addAll({
        'subject': subject,
        'proposal': proposal,
        'comment': comment ?? '',
      }.entries);

      final response = await Template().postHttp(
        "${AppConstantUrl.CREATE_LIST_QUESTIONS}$GUID",
        formData,
      );

      return ApiStatus.success(ListquestionsGetAllEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<ListquestionsDownloadEntity>> downloadFile(
      String GUID, String fileName) async {
    try {
      final response = await Template().getHttp(
        "${AppConstantUrl.DOWNLOAD_FILE}$GUID/$fileName",
        responseType: ResponseType.bytes,
      );
      return ApiStatus.success(ListquestionsDownloadEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<ListquestionsGetAllEntity>> assignQuestions(
      String GUID, String empGUID) async {
    try {
      final response = await Template()
          .postHttp("${AppConstantUrl.ASSIGN_QUESTIONS}$GUID/$empGUID", null);
      return ApiStatus.success(ListquestionsGetAllEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<ListquestionsGetAllEntity>> noteStatusDone(
    String GUID,
  ) async {
    try {
      final response = await Template()
          .postHttp("${AppConstantUrl.DONE_QUESTIONS}$GUID", null);
      return ApiStatus.success(ListquestionsGetAllEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<ListquestionsGetAllEntity>> deleteQuestions(
      String GUID) async {
    try {
      final response = await Template()
          .delHttp("${AppConstantUrl.DELETE_QUESTIONS}$GUID", null);
      return ApiStatus.success(ListquestionsGetAllEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }
}
