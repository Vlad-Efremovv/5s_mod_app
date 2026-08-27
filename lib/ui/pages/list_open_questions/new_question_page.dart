import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lean_production/ui/common/style/standard_text.dart';
import 'package:lean_production/ui/common/style/title_text.dart';
import 'package:lean_production/ui/common/values/colors.dart';
import 'package:lean_production/ui/common/widgets/navigation_button.dart';
import 'package:lean_production/ui/common/widgets/card.dart';
import 'package:lean_production/ui/common/widgets/custom_text_field.dart';

import '../../../main.dart';
import '../../common/style/app_text.dart';
import '../../common/style/data_style.dart';
import '../../common/widgets/flutter_toast.dart';
import 'bloc/list_questions_cubit.dart';
import 'bloc/list_questions_state.dart';

/// Создание нового вопроса
class NewQuestionPagePage extends StatefulWidget {
  const NewQuestionPagePage({super.key});

  @override
  State<NewQuestionPagePage> createState() => _NewQuestionPagePageState();
}

class _NewQuestionPagePageState extends State<NewQuestionPagePage> {
  TextEditingController authorController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController subjectController = TextEditingController();

  late List<File> _selectedFiles = [];
  late String elGUID = 'qwe';

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    authorController.dispose();
    dateController.dispose();
    titleController.dispose();
    subjectController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final currentState = context
        .read<ListQuestionsCubit>()
        .state;

    // получение основной ифны о пользаке
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (ModalRoute.of(context)?.settings.arguments == null) return;
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

      if (args.isEmpty) return;

      final selectElement = currentState.listQuestions
          .whenOrNull(data: (data) => data[args['index']])!;
      titleController.text = selectElement.proposal;
      subjectController.text = selectElement.subject;
      elGUID = selectElement.GUID;
    });

    authorController.text = currentState.author;
    dateController.text = getDateFormat(DateTime.now().toString());
  }

  void _addFile(String path) {
    if (_selectedFiles.length < 5) {
      setState(() {
        _selectedFiles.add(File(path));
      });
    } else {
      toastInfo(msg: "Превышено количество файлов (макс. 5)");
    }
  }

  Future<void> _pickImageFromCamera() async {
    try {
      final pickedFile =
          await ImagePicker().pickImage(source: ImageSource.camera);
      if (pickedFile != null) {
        _addFile(pickedFile.path);
      } else {
        toastInfo(msg: "Вы не выбрали файл");
      }
    } catch (e) {
      toastInfo(msg: "Ошибка при выборе изображения: $e");
    }
  }

  Future<void> _pickMultiple() async {
    try {
      final pickedFiles = await ImagePicker().pickMultipleMedia(limit: 5);
      if (pickedFiles.isNotEmpty) {
        for (var file in pickedFiles) {
          _addFile(file.path);
        }
      } else {
        toastInfo(msg: "Вы не выбрали файлы");
      }
    } catch (e) {
      toastInfo(msg: "Ошибка при выборе изображений: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:AppText(text: "Создать вопрос")),
      body: BlocConsumer<ListQuestionsCubit, ListQuestionsState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(15),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildTextField("Автор", authorController, readOnly: true),
                  _buildTextField("Дата", dateController, readOnly: true),
                  _buildTextField("Тема", titleController, maxLines: 3),
                  _buildTextField("Описание", subjectController, maxLines: 5),
                  const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: TitleText(text: "Файлы (не более 5шт)")),
                  _buildActionButtons(),
                  // лист выбранных файлов с возможнстью отмены
                  if (_selectedFiles.isNotEmpty)
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: CustomCard(
                            widths: double.infinity,
                            child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: SingleChildScrollView(
                                  child: Column(
                                      children: List.generate(
                                          _selectedFiles.length,
                                          (index) => Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 3),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: GestureDetector(
                                                        onTap: () {},
                                                        child: StandardText(
                                                          text: _selectedFiles[
                                                                  index]
                                                              .path
                                                              .substring(_selectedFiles[
                                                                          index]
                                                                      .path
                                                                      .lastIndexOf(
                                                                          '/') +
                                                                  1),
                                                          color:
                                                              AppColors.blueOK,
                                                        ),
                                                      ),
                                                    ),
                                                    IconButton(
                                                        onPressed: () =>
                                                            setState(() =>
                                                                _selectedFiles
                                                                    .removeAt(
                                                                        index)),
                                                        icon: const Icon(
                                                          Icons
                                                              .highlight_remove_outlined,
                                                          color:
                                                              AppColors.blueOK,
                                                        ))
                                                  ])))),
                                )))),
                  SizedBox(
                      width: double.infinity,
                      child: buttonForward("Отправить", radius: 20, () async {
                        navigatorKey.currentState?.pop();
                        await context.read<ListQuestionsCubit>().saveQuestions(
                            elGUID,
                            _selectedFiles,
                            titleController.text ?? '',
                            subjectController.text ?? '');
                      }))
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool readOnly = false, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: CustomTextFielders(
        labelText: label,
        readOnly: readOnly,
        max: maxLines,
        controller: controller,
        newValue: (String text) => controller.text = text,
      ),
    );
  }

  /// кнопки камеры и файлов
  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        FloatingActionButton(
          onPressed: _pickImageFromCamera,
          backgroundColor: Colors.grey,
          heroTag: 'cameraBtn',
          child: const Icon(
            Icons.photo_camera_outlined,
            color: AppColors.white,
          ),
        ),
        const SizedBox(width: 10),
        FloatingActionButton(
          onPressed: _pickMultiple,
          backgroundColor: Colors.grey,
          heroTag: 'fileBtn',
          child: const Icon(
            Icons.note_add_outlined,
            color: AppColors.white,
          ),
        ),
      ],
    );
  }
}
