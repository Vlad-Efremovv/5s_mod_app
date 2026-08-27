import '../export.dart';

class CardQuestions extends StatefulWidget {
  const CardQuestions({
    super.key,
    required this.data,
    required this.quesIndex,
  });

  final AuditGetTestTestEntity data;
  final int quesIndex;

  @override
  State<CardQuestions> createState() => _CardQuestionsState();
}

class _CardQuestionsState extends State<CardQuestions> {
  TextEditingController txtController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    txtController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    txtController.text = widget.data.questions[widget.quesIndex].comment;
    return CustomCard(
        widths: double.infinity,
        child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(children: [
              TitleText(text: widget.data.questions[widget.quesIndex].value),
              const SizedBox(height: 10),

              // дропер для выбора оценки
              Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: CustomDropdownButtonFormField(
                      dropList: EVALUATION,
                      dropFirstIndex:
                          widget.data.questions[widget.quesIndex].evaluation,
                      colorError:
                          widget.data.questions[widget.quesIndex].evaluation,
                      onChanged: (evaluation) {
                        setState(() {
                          widget.data.questions[widget.quesIndex].evaluation =
                              evaluation;
                        });
                      },
                      size: MediaQuery.of(context).size.width)),

              // поле для комента
              CustomTextFielders(
                  controller: txtController,
                  prefixIcon: Padding(
                      padding: const EdgeInsets.all(12.5),
                      child: SvgPicture.asset(COMMENT_ICON,
                          color: AppColors.fieldText)),
                  max: 7,
                  newValue: (comment) {
                    txtController.text = comment;
                    widget.data.questions[widget.quesIndex].comment = comment;
                    setState(() {});
                  })
            ])));
  }
}
