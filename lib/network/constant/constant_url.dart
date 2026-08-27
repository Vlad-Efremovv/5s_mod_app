// ignore_for_file: constant_identifier_names

abstract class AppConstantUrl {
  static const GLOB_URL_ = "";
  static const GLOB_URL = "";

  //авторизация
  static const GET_SMS = "$GLOB_URL/auth/getSms"; //получение sms
  static const COMMIT_SMS_CODE = "$GLOB_URL/auth/commitSmsCode"; // проверка смс
  static const NEW_TOKEN = "$GLOB_URL/auth/access-token"; // выдать новые токены
  static const GET_USER_INFO =
      "$GLOB_URL/user/userInfo"; // все данные пользователя

  //5s
  static const GET_SELF_AUDIT =
      "$GLOB_URL/audit/getSelfAuditsAndPassed"; // самоаудиты
  static const GET_AUDIT_PASSED_SCHEDULED =
      "$GLOB_URL/audit/getAuditsAndPassed"; // все по аудиту
  static const TEST_ASSIGN_TOGGLE =
      "$GLOB_URL/audit/toggleAssign"; // назначить/удалить опрос
  static const GET_INDICATOR = "$GLOB_URL/audit/getIndicator"; //индикатор

  //event plan
  static const GET_EVENT_PLAN =
      "$GLOB_URL/audit/getEventPlan"; // все по плану мераприятию
  static const POST_GENERATE_EVENT_PLAN = "$GLOB_URL/audit/generatePlan";

  //аналитика
  static const GET_ANALYTICS = "$GLOB_URL/analytics/getAnalytics"; //аналитика

  // лист вопросов
  static const GET_LIST_QUESTIONS =
      "$GLOB_URL/list/questions/getAll"; // получить все вопросы
  static const CREATE_LIST_QUESTIONS =
      "$GLOB_URL/list/questions/upsert/"; // создать новый вопрос
  static const DOWNLOAD_FILE =
      "$GLOB_URL/list/questions/download/"; // скачать тест
  static const ASSIGN_QUESTIONS =
      "$GLOB_URL/list/questions/assign/"; // назначить на когото тест
  static const DONE_QUESTIONS =
      "$GLOB_URL/list/questions/done/"; // статус готово на вопрос
  static const DELETE_QUESTIONS =
      "$GLOB_URL/list/questions/del/"; // удаление вопроса

  //Посещаемость
  static const GET_ATTENDANCE =
      "$GLOB_URL/attendance/getAll/"; //получить лист посещаемость на месяц
  static const CREATE_ENTRY =
      "$GLOB_URL/attendance/postCreateEntry"; //записать посещение + GET_ATTENDANCE в ответ

  //ADM
  static const GET_ADMIN =
      "$GLOB_URL/user/getAdmin"; //получить лист посещаемость на месяц
  static const SAVE_EDIT_USER =
      "$GLOB_URL/user/saveEdit"; //сохранить изменения пользователя

  //Лист тестирования
  static const GET_TEST = "$GLOB_URL/audit/getTest/";
  static const GET_TEST_EVENT =
      "$GLOB_URL/audit/getPoolEventPlan/"; //получить лист посещаемость на месяц
  static const RECORDING_TEST =
      "$GLOB_URL/audit/writeDownResult"; //получить лист посещаемость на месяц

  static const GET_MY_REPORT =
      "$GLOB_URL/support/myReport"; //Получить все мои репорты
  static const POST_REPORT = "$GLOB_URL/support/general"; //Создать репорт
  static const POST_PHONE_REPORT = "$GLOB_URL/support/phone"; //Создать репорт
}
