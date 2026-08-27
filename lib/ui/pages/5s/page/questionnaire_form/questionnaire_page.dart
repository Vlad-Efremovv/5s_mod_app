import 'export.dart';

/// Экран для прохождения тестирования(общий экран тестов)
class QuestionnaireFormPage extends StatefulWidget {
  const QuestionnaireFormPage({super.key});

  @override
  State<QuestionnaireFormPage> createState() => _QuestionnaireFormState();
}

class _QuestionnaireFormState extends State<QuestionnaireFormPage> {
  int indexPage = 0;
  ScrollController horizontalScrollController = ScrollController();
  List<TextEditingController> controllers = [];

  @override
  void initState() {
    super.initState();

    // Загрузка аргументов
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      context.read<QuestionnaireCubit>().loadData(arguments: args);
    });
  }

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () async {
              await context.read<QuestionnaireCubit>().saveLocal();

              navigatorKey.currentState?.pop();
            },
            icon: const Icon(Icons.arrow_back),
          ),
          title: const AppBarKscLogo(color: AppColors.mainKsc),
          actions: [
            IconButton(
                onPressed: () async {
                  if (await context
                      .read<QuestionnaireCubit>()
                      .checkingEmpty()) {
                    toastInfo(msg: "Заполните все поля");
                    return;
                  }

                  final save = context.read<QuestionnaireCubit>().state.save;
                  final totalScore =
                      context.read<QuestionnaireCubit>().getTotalScore();

                  showExitPool(context, save, totalScore);
                },
                icon: SvgPicture.asset(
                  SVG_SAVE,
                  width: 35,
                  height: 35,
                  color: AppColors.fieldText,
                ))
          ],
        ),
        body: BlocConsumer<QuestionnaireCubit, QuestionnaireState>(
            listener: (context, state) {
          state.test.whenOrNull(data: (data) {
            // Поп для возможности начать уже начатый тест (грузится из сторадч)
            if (state.oldTest) {
              showOldPool(context);
            }
          });
        }, builder: (context, state) {
          return state.test.when(
              idle: () => const LoadingAnimation(),
              loading: () => const LoadingAnimation(),
              error: (err) => const Center(
                    child: StandardText(
                        text: "Ошибка при загрузке данных, попробуйте снова"),
                  ),
              data: (data) {
                // Инициализируем контроллеры для каждого вопроса при загрузке данных
                if (controllers.length != data[indexPage].questions.length) {
                  controllers = List.generate(data[indexPage].questions.length,
                      (index) => TextEditingController());
                  for (int i = 0; i < controllers.length; i++) {
                    controllers[i].text = data[indexPage].questions[i].comment;
                  }
                }

                return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                              children: List.generate(
                                  data.length,
                                  (index) => buttonForward(
                                      //  алгоритм который выводит уровень тестирования
                                      //  добавляет количестков баллов по оценкам и пропускает если 0
                                      "${data[index].level}C - "
                                      "${data.where((el) => el.level == data[index].level)
                                          .map((el) => el.questions.where((question) => question.evaluation > 0) // Пропускаем нулевые элементы
                                          .fold(0, (a, b) => a + (b.evaluation - 1))).reduce((a, b) => a + b)}",
                                      () => setState(() {
                                            indexPage = index;
                                            horizontalScrollController
                                                .jumpTo(0);
                                          }),
                                      radius: 15,
                                      elevation: indexPage == index ? 0 : 1,
                                      color: indexPage == index
                                          ? AppColors.mainKsc
                                          : AppColors.white,
                                      colorTxt: indexPage != index
                                          ? Colors.black
                                          : AppColors.white)))),
                      Expanded(
                          child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: SingleChildScrollView(
                                  controller: horizontalScrollController,
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Padding(
                                            padding: const EdgeInsets.all(5),
                                            child: TitleText(
                                                text:
                                                    "${data[indexPage].name} ${data[indexPage].level}C",
                                                textAlign: TextAlign.start)),
                                        ...List.generate(
                                            data[indexPage].questions.length,
                                            (quesIndex) => CardQuestions(
                                                data: data[indexPage],
                                                quesIndex: quesIndex))
                                      ]))))
                    ]);
              });
        }));
  }

  /// поп сохранения тестирования
  void showExitPool(BuildContext context, bool save, String totalScore) {
    showDialog(
        context: context,
        builder: (BuildContext dialogContext) {
          return CustomAlertDialog(
              title: "Закончить\nтестирование?",
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                if (!save)
                  StandardText(
                      textAlign: TextAlign.center,
                      text: "Результаты пробного\n аудита не сохраняются"),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: StandardText(text: "Общий балл: $totalScore"),
                ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buttonCancel(),
                      Expanded(
                        child: buttonForward("Закончить", () async {
                          if (!save) {
                            navigatorKey.currentState?.pop();
                            navigatorKey.currentState?.pop();
                            return;
                          }

                          if (await context
                                  .read<QuestionnaireCubit>()
                                  .recording() ==
                              200) {
                            navigatorKey.currentState?.pop();
                            navigatorKey.currentState?.pop();
                          }
                          navigatorKey.currentState?.pop();
                        }),
                      )
                    ])
              ]));
        });
  }

  /// поп для выбора старого тетирования\нового
  void showOldPool(BuildContext context) {
    showDialog<void>(
        context: context,
        builder: (BuildContext dialogContext) {
          return CustomAlertDialog(
              title: "У вас есть начатый тест.\n Хотите продолжить?",
              child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        buttonForward("Да", () {
                          navigatorKey.currentState?.pop();
                          context.read<QuestionnaireCubit>().loadOldTest();
                        }),
                        buttonForward(
                            "Нет",
                            () => {
                                  Global.secureStorageService
                                      .deleteSecureData("testStarted"),
                                  navigatorKey.currentState?.pop()
                                })
                      ])));
        });
  }
}
