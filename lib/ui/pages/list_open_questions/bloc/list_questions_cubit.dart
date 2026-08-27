import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/global.dart';
import 'package:lean_production/network/model/listquestions_get_all_entity.dart';
import 'package:lean_production/network/until/result_state.dart';
import 'package:lean_production/ui/common/widgets/flutter_toast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../network/api/list_questions.dart';
import 'list_questions_state.dart';

class ListQuestionsCubit extends Cubit<ListQuestionsState> {
  ListQuestionsCubit()
      : super(ListQuestionsState(
          listQuestions: const ResultState.idle(),
          archiveListQuestions: [],
          allUser: [],
          roleId: 0,
          author: "",
          userName: "",
          isLoading: false,
          buttonNavigateName: [],
        ));

  loadData() async {
    emit(state.copyWith(
        listQuestions: const ResultState.loading(),
        buttonNavigateName: ["Актуальные", "Архив"]));

    int roleId = int.parse(
        (await Global.secureStorageService.readSecureData("roleId"))
            .toString());

    String fullName =
        (await Global.secureStorageService.readSecureData("fullName"))
            .toString();

    String userName =
        (await Global.secureStorageService.readSecureData("userName"))
            .toString();

    final result = await ApiClientListQuestions().getListQuestions();
    result.when(success: (data) {
      emit(state.copyWith(
        listQuestions: ResultState.data(
            (data.allQuestions?.where((a) => a.status < 2).toList() ?? [])
              ..sort((a, b) => a.createdAt.compareTo(b.createdAt))),
        archiveListQuestions:
            (data.allQuestions?.where((a) => a.status == 2).toList() ?? [])
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
        allUser: data.allUser ?? [],
        roleId: roleId,
        author: fullName,
        userName: userName,
      ));
    }, fail: (error) {
      print(error);
      emit(state.copyWith(listQuestions: ResultState.error(error)));
    });
  }

  saveQuestions(
    String GUID,
    List<File> selectFiles,
    String subject,
    String proposal, {
    String? comment,
  }) async {
    if ('' == subject || proposal == '') {
      return toastInfo(msg: "Заполните тему и описание");
    }

    emit(state.copyWith(listQuestions: const ResultState.loading()));

    final result = await ApiClientListQuestions().createListQuestions(
      GUID,
      selectFiles,
      subject,
      proposal,
      comment: comment,
    );

    result.when(success: (data) async {
      toastInfo(msg: "Сохранено");
      await loadData();
    }, fail: (error) async {
      print(error);
      toastInfo(msg: "Произошла ошибка создания\nПовторите попытку позже");
      await loadData();
    });
  }

  /// загрузка файла вопроса
  download(String GUID, String fileName) async {
    toastInfo(msg: "Файл загружается");

    emit(state.copyWith(isLoading: true));

    var status = await Permission.storage.status;
    if (!status.isGranted) {
      final plugin = DeviceInfoPlugin();
      final android = await plugin.androidInfo;

      final storageStatus = android.version.sdkInt < 29
          ? await Permission.storage.request()
          : PermissionStatus.granted;

      if (storageStatus == PermissionStatus.granted) {
        _startDownload(GUID, fileName);
      } else if (storageStatus == PermissionStatus.denied) {
        toastInfo(msg: "Разрешение на запись в память не предоставлено");
        emit(state.copyWith(isLoading: false));
      } else if (storageStatus == PermissionStatus.permanentlyDenied) {
        openAppSettings();
      }
    } else {
      _startDownload(GUID, fileName);
    }
  }

  String getDeviceInternalPath(dir) {
    List<String> comp = dir.path.split('/');
    List<String> trunc = comp.sublist(1, 4);
    return trunc.join('/');
  }

  void _startDownload(String GUID, String fileName) async {
    final result = await ApiClientListQuestions().downloadFile(GUID, fileName);
    print(result);

    result.when(
      success: (data) async {
        List<int> bytes = data.buffer.data;

        Directory? downloadsDirectory;
        if (Platform.isAndroid) {
          final directory = await getDownloadsDirectory();
          final storage = getDeviceInternalPath(directory);

          downloadsDirectory = Directory('/$storage/Download');
          if (!await downloadsDirectory.exists()) {
            downloadsDirectory = await getExternalStorageDirectory();
          }
        } else if (Platform.isIOS) {
          downloadsDirectory = await getDownloadsDirectory();
        } else {
          toastInfo(msg: "Платформа не поддерживается");
          emit(state.copyWith(isLoading: false));
          return;
        }

        if (downloadsDirectory == null) {
          toastInfo(msg: "Не удалось получить папку загрузок");
          emit(state.copyWith(isLoading: false));
          return;
        }

        String filePath = '${downloadsDirectory.path}/$fileName';
        File file = File(filePath);

        try {
          await file.writeAsBytes(bytes);
          toastInfo(msg: "Файл загружен\n$fileName");
        } catch (e) {
          toastInfo(msg: "Ошибка при сохранении файла");
          print('Ошибка при записи массива байтов в файл: $e');
        } finally {
          emit(state.copyWith(isLoading: false));
        }
      },
      fail: (error) {
        print(error);
        toastInfo(msg: "Ошибка скачивания");
        emit(state.copyWith(isLoading: false));
      },
    );
  }

  /// назначение тестирования на сотрудника
  assignQuestions(String GUID, String empGUID) async {
    final result = await ApiClientListQuestions().assignQuestions(
      GUID,
      empGUID,
    );

    result.when(success: (data) {
      emit(state.copyWith(
        listQuestions: ResultState.data(
            (data.allQuestions?.where((a) => a.status < 2).toList() ?? [])
              ..sort((a, b) => a.createdAt.compareTo(b.createdAt))),
        archiveListQuestions:
            (data.allQuestions?.where((a) => a.status == 2).toList() ?? [])
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
        allUser: data.allUser ?? [],
      ));
      toastInfo(msg: "Вопрос назначен");
      print("success");
    }, fail: (error) {
      print(error);
      toastInfo(msg: "Ошибка назначения");
      emit(state.copyWith(
        listQuestions: ResultState.error(error),
        archiveListQuestions: [],
      ));
    });
  }

  /// обновленеи статуса вопроса
  noteStatusDone(String GUID) async {
    final result = await ApiClientListQuestions().noteStatusDone(GUID);

    result.when(success: (data) {
      emit(state.copyWith(
        listQuestions: ResultState.data(
            (data.allQuestions?.where((a) => a.status < 2).toList() ?? [])
              ..sort((a, b) => a.createdAt.compareTo(b.createdAt))),
        archiveListQuestions:
            (data.allQuestions?.where((a) => a.status == 2).toList() ?? [])
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
        allUser: data.allUser ?? [],
      ));
      print("success");
      toastInfo(msg: "Статус обновлен");
    }, fail: (error) {
      print(error);
      toastInfo(msg: "Ошибка обновления статуса");
      emit(state.copyWith(
        listQuestions: ResultState.error(error),
        archiveListQuestions: [],
      ));
    });
  }

  /// удаление вопроса
  deleteQuestions(String GUID) async {
    final result = await ApiClientListQuestions().deleteQuestions(GUID);

    result.when(success: (data) {
      emit(state.copyWith(
        listQuestions: ResultState.data(
            (data.allQuestions?.where((a) => a.status < 2).toList() ?? [])
              ..sort((a, b) => a.createdAt.compareTo(b.createdAt))),
        archiveListQuestions:
            (data.allQuestions?.where((a) => a.status == 2).toList() ?? [])
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
        allUser: data.allUser ?? [],
      ));
      print("success");
      toastInfo(msg: "Удалено");
    }, fail: (error) {
      print(error);
      toastInfo(msg: "Ошибка удаления");
      emit(state.copyWith(listQuestions: ResultState.error(error)));
    });
  }

  selectQuestions(ListquestionsGetAllAllQuestionsEntity data) {
    emit(state.copyWith(selectQuestions: data));
  }
}
