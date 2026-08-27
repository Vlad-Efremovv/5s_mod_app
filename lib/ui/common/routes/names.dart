// ignore_for_file: constant_identifier_names

class AppRoutes {
  // авторизация
  static const AUTH = "/";
  static const AUTH_SMS = "/sms_pin";
  static const AUTH_PIN = "/pin";
  static const SETTING = "/setting";

  //главное меню
  static const OPTIONS = '/options';
  static const PROFILE = '/profile';

  //в главном меню
  //web
  static const WIKI = '/wiki'; //wiki
  static const WIKI_TEACHING = '/wiki_teaching'; //обучение

  //card
  static const LIST_QUESTIONS = "/list_questions"; //лист открытых вопросов
    static const CREATE_QUESTIONS = "/create_questions"; //создать открытых вопросов

  static const ATTENDANCE = "/attendance"; //Посещаемость
  static const ANALYTICS = "/analytics"; //Аналитика
  static const S = "/5s"; //5s производство

  static const SUPPORT = "/support"; //лист открытых вопросов

  //5s
  static const S_AUDIT = '/audit'; // аудиты
  static const S_SELF_AUDIT = "/selfaudit"; // самоаудиты
  static const S_EVENT_PLAN = "/event_plan"; //план мероприятий
  static const S_POOL = "/poll"; //проход тестов
  static const INDICATOR = "/indicator"; //Аналитика

  static const ADM = "/adm"; // админ
  static const ADM_EDIT = "/adm_edit"; // админ
}
