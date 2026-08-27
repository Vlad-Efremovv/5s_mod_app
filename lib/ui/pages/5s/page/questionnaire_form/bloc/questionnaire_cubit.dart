import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/global.dart';
import 'package:lean_production/network/model/audit_get_test_entity.dart';
import 'package:lean_production/ui/common/widgets/flutter_toast.dart';

import '../../../../../../network/api/poll.dart';
import '../../../../../../network/model/local_entity.dart';
import '../../../../../../network/until/result_state.dart';
import 'questionnaire_state.dart';

class QuestionnaireCubit extends Cubit<QuestionnaireState> {
  QuestionnaireCubit()
      : super(const QuestionnaireState(
          type: 0,
          save: false,
          testLevel: 0,
          testId: 0,
          testGUID: "",
          divisionId: 0,
          test: ResultState.idle(),
          oldTest: false,
        ));

  loadData({Map<String, dynamic>? arguments}) async {
    emit(state.copyWith(test: const ResultState.loading(), oldTest: false));

    if (arguments == null) {
      return emit(state.copyWith(test: const ResultState.error('')));
    }

    print(arguments);

    final response = arguments['testGUID'] == null
        ? await ApiClientPoll()
            .getTest(arguments['testLevel'] ?? 0, arguments['type'] ?? 0)
        : await ApiClientPoll().getPoolEventPlan(arguments['testGUID'] ?? '');

    response.when(success: (data) async {
      emit(state.copyWith(
          type: arguments['type'],
          save: arguments['save'],
          testLevel: arguments['testLevel'],
          testId: arguments['testId'] ?? 0,
          testGUID: arguments['testGUID'] ?? "",
          divisionId: arguments['divisionId'] ?? 0,
          test: ResultState.data(
              (data.test ?? [])..sort((a, b) => a.level.compareTo(b.level))),
          oldTest:
              (await Global.secureStorageService.readSecureData('testStarted'))
                      .toString() !=
                  "null"));
      print(data);
    }, fail: (error) {
      print(error);
      emit(state.copyWith(test: ResultState.error(error)));
    });
  }

  /// Запись пройденного тестирования
  Future<int?> recording() async {
    // удаление локальной версии теста
    await Global.secureStorageService.deleteSecureData("testStarted");

    final response = await state.test.whenOrNull(data: (data) async {
      print(state.divisionId);
      print(state.testId);
      print(data);
      return await ApiClientPoll().recordingTest(
        state.divisionId,
        state.testId,
        data,
      );
    });

    // Check if response is null
    if (response == null) {
      print("Failed to retrieve test data.");
      return null;
    }

    return response.when(success: (data) {
      print("12121212121212");
      toastInfo(msg: data.message);
      print(data);
      return data.statusCode;
    }, fail: (error) {
      print(error);
      toastInfo(msg: "Ошибка сохранения\nПопробуйте еще раз");
      return 500;
    });
  }

  /// Проверка, что на всех вопросах есть оценки
  Future<bool> checkingEmpty() async {
    state.test.whenOrNull(
      data: (data) => data.forEach((el) =>
          el.questions.forEach((evaluation) => print(evaluation.evaluation))),
    );

    return await state.test.whenOrNull(
          data: (data) => !data.every((el) =>
              el.questions.every((evaluation) => evaluation.evaluation != 0)),
        ) ??
        false;
  }

  /// Кол балов за тест
  String getTotalScore() {
    int totalScore = 0;
    state.test.whenOrNull(
      data: (data) => data.forEach((el) => el.questions
          .forEach((evaluation) => totalScore += evaluation.evaluation - 1)),
    );

    return totalScore.toString();
  }

  /// Сохранение локально начатого тестирования в локал сторадж
  saveLocal() async {
    final testJson = state.test
        .whenOrNull(data: (data) => data.map((data) => data).toList());

    final arg = {
      "type": state.type,
      "save": state.save,
      "testLevel": state.testLevel,
      "testId": state.testId,
      "testGUID": state.testId,
      "divisionId": state.divisionId,
    };

    await Global.secureStorageService.writeSecureData(
        "testStarted", jsonEncode({"arg": arg, "test": testJson}).toString());

    toastInfo(msg: "Вы можете вернутся к тесты позже");
  }

  /// Загрузка локально сохраненного тестирования
  loadOldTest() async {
    //emit(state.copyWith(test: const ResultState.loading(), oldTest: false));
    var data = (await Global.secureStorageService.readSecureData('testStarted'))
        .toString();

    if (data == "null") {
      toastInfo(msg: "Начатый тест не найден");
      emit(state.copyWith(oldTest: false));
    }

    final jsonMap = LocalEntity.fromJson(jsonDecode(data));

    final test = jsonMap.test!
        .map((el) => AuditGetTestTestEntity(
              GUID: el.GUID,
              name: el.name,
              level: el.level,
              minResult: el.minResult,
              questions: el.questions
                  .map((question) => AuditGetTestTestQuestionsEntity(
                        id: question.id,
                        value: question.value,
                        type: question.type,
                        comment: question.comment,
                        evaluation: question.evaluation,
                      ))
                  .toList(),
            ))
        .toList();

    if (jsonMap.arg != null && jsonMap.test != null) {
      emit(state.copyWith(
        type: jsonMap.arg!.type,
        save: jsonMap.arg!.save,
        testLevel: jsonMap.arg!.testLevel,
        testId: jsonMap.arg!.testId,
        divisionId: jsonMap.arg!.divisionId,
        test: ResultState.data(test),
        oldTest: false,
      ));
    }

    print(data);
  }
}
