import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/ui/auth/phone/bloc/phone_cubit.dart';
import 'package:lean_production/ui/auth/phone/phone_auth_page.dart';
import 'package:lean_production/ui/auth/pin/bloc/pin_cubit.dart';
import 'package:lean_production/ui/auth/pin/pin_page.dart';
import 'package:lean_production/ui/auth/sms/bloc/sms_cubit.dart';
import 'package:lean_production/ui/auth/sms/sms_page.dart';
import 'package:lean_production/ui/pages/5s/5s.dart';
import 'package:lean_production/ui/pages/5s/bloc/5s_cubit.dart';
import 'package:lean_production/ui/pages/5s/page/analytics/analytics.dart';
import 'package:lean_production/ui/pages/5s/page/analytics/bloc/analytics_cubit.dart';
import 'package:lean_production/ui/pages/5s/page/audit/audit_page.dart';
import 'package:lean_production/ui/pages/5s/page/audit/bloc/audit_cubit.dart';
import 'package:lean_production/ui/pages/5s/page/event_plan/bloc/event_plan_cubit.dart';
import 'package:lean_production/ui/pages/5s/page/event_plan/event_plan.dart';
import 'package:lean_production/ui/pages/5s/page/indicator/bloc/indicator_cubit.dart';
import 'package:lean_production/ui/pages/5s/page/indicator/indicator.dart';
import 'package:lean_production/ui/pages/5s/page/questionnaire_form/bloc/questionnaire_cubit.dart';
import 'package:lean_production/ui/pages/5s/page/questionnaire_form/questionnaire_page.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/bloc/selfaudit_cubit.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/selfaudit_page.dart';
import 'package:lean_production/ui/pages/adm/adm_page.dart';
import 'package:lean_production/ui/pages/adm/bloc/adm_cubit.dart';
import 'package:lean_production/ui/pages/adm/edit_adm_page.dart';
import 'package:lean_production/ui/pages/attendance/attendance.dart';
import 'package:lean_production/ui/pages/attendance/bloc/attendance_cubit.dart';
import 'package:lean_production/ui/pages/list_open_questions/bloc/list_questions_cubit.dart';
import 'package:lean_production/ui/pages/list_open_questions/list_questions.dart';
import 'package:lean_production/ui/pages/list_open_questions/new_question_page.dart';
import 'package:lean_production/ui/pages/options/bloc/options_cubit.dart';
import 'package:lean_production/ui/pages/options/options_page.dart';
import 'package:lean_production/ui/pages/options/profile_page.dart';
import 'package:lean_production/ui/pages/support/bloc/support_cubit.dart';
import 'package:lean_production/ui/pages/support/support.dart';
import 'package:lean_production/ui/pages/wiki/wiki.dart';
import 'package:lean_production/ui/pages/wiki_teaching/wiki_teaching.dart';

import 'names.dart';

class AppPages {
  static List<PageEntity> routes() {
    return [
      // авторизация
      PageEntity(
          route: AppRoutes.AUTH,
          page: const PhonePage(),
          bloc: BlocProvider(create: (_) => PhoneCubit())),
      PageEntity(
          route: AppRoutes.AUTH_SMS,
          page: const SmsPage(),
          bloc: BlocProvider(create: (_) => SmsCubit())),
      PageEntity(
          route: AppRoutes.AUTH_PIN,
          page: const PinPage(),
          bloc: BlocProvider(create: (_) => PinCubit())),
      PageEntity(
          route: AppRoutes.SUPPORT,
          page: const SupportPage(),
          bloc: BlocProvider(create: (_) => SupportCubit())),

      //главноt меню
      PageEntity(
          route: AppRoutes.OPTIONS,
          page: const OptionsPage(),
          bloc: BlocProvider(create: (_) => OptionsCubit())),
      PageEntity(
          route: AppRoutes.PROFILE,
          page: const ProfilePage(),
          bloc: BlocProvider(create: (_) => OptionsCubit())),

      //в главном меню
      //web
      PageEntity(
          route: AppRoutes.WIKI,
          page: const WikiPage(),
          bloc: BlocProvider(create: (_) => SupportCubit())),
      PageEntity(
          route: AppRoutes.WIKI_TEACHING,
          page: const WikiTeachingPage(),
          bloc: BlocProvider(create: (_) => SupportCubit())),

      //card
      PageEntity(
          route: AppRoutes.LIST_QUESTIONS,
          page: const ListQuestionsPage(),
          bloc: BlocProvider(create: (_) => ListQuestionsCubit())),
        PageEntity(
            route: AppRoutes.CREATE_QUESTIONS,
            page: const NewQuestionPagePage(),
            bloc: BlocProvider(create: (_) => ListQuestionsCubit())),
      //ADM
      PageEntity(
          route: AppRoutes.ADM,
          page: const AdmPage(),
          bloc: BlocProvider(create: (_) => AdmCubit())),
        PageEntity(
            route: AppRoutes.ADM_EDIT,
            page: const EditAdmPage(),
            bloc: BlocProvider(create: (_) => ListQuestionsCubit())),

      PageEntity(
          route: AppRoutes.ANALYTICS,
          page: const AnalyticsPage(),
          bloc: BlocProvider(create: (_) => AnalyticsCubit())),
      PageEntity(
          route: AppRoutes.ATTENDANCE,
          page: const AttendancePage(),
          bloc: BlocProvider(create: (_) => AttendanceCubit())),
      PageEntity(
          route: AppRoutes.S,
          page: const S_Page(),
          bloc: BlocProvider(create: (_) => S_Cubit())),

      //5s
      PageEntity(
          route: AppRoutes.S_AUDIT,
          page: const AuditPage(),
          bloc: BlocProvider(create: (_) => AuditCubit())),
      PageEntity(
          route: AppRoutes.S_SELF_AUDIT,
          page: const SelfAuditPage(),
          bloc: BlocProvider(create: (_) => SelfAuditCubit())),
      PageEntity(
          route: AppRoutes.S_EVENT_PLAN,
          page: const EventPlanPage(),
          bloc: BlocProvider(create: (_) => EventPlanCubit())),
      PageEntity(
          route: AppRoutes.INDICATOR,
          page: const IndicatorPage(),
          bloc: BlocProvider(create: (_) => IndicatorCubit())),
      PageEntity(
          route: AppRoutes.S_POOL,
          page: const QuestionnaireFormPage(),
          bloc: BlocProvider(create: (_) => QuestionnaireCubit())),

    ];
  }

  static List<dynamic> allBlocProviders(BuildContext context) {
    List<dynamic> blocProviders = <dynamic>[];
    for (var bloc in routes()) {
      blocProviders.add(bloc.bloc);
    }
    return blocProviders;
  }

  static PageRoute generateRouteSettings(RouteSettings settings) {
    if (settings.name != null) {
      var result = routes().where((element) => element.route == settings.name);
      if (result.isNotEmpty) {
        return PageRouteBuilder(
            pageBuilder: (_, __, ___) => result.first.page,
            transitionDuration: const Duration(milliseconds: 500),
            transitionsBuilder: (_, animation, __, child) {
              const beginOffset = Offset(1.0, 0.0); // Slide from right to left
              const endOffset = Offset.zero; // Slide to the center
              var offsetTween =
                  Tween<Offset>(begin: beginOffset, end: endOffset);
              var offsetAnimation = animation
                  .drive(CurveTween(curve: Curves.easeInOut))
                  .drive(offsetTween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
            settings: settings);
      }
    }
    return MaterialPageRoute(
        builder: (_) => const PhonePage(), settings: settings);
  }
}

class PageEntity {
  String route;
  Widget page;
  dynamic bloc;

  PageEntity({required this.route, required this.page, this.bloc});
}
