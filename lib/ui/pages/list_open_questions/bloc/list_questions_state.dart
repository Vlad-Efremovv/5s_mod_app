import 'package:lean_production/network/until/result_state.dart';

import '../../../../network/model/listquestions_get_all_entity.dart';

class ListQuestionsState {
  ResultState<List<ListquestionsGetAllAllQuestionsEntity>> listQuestions;
  List<ListquestionsGetAllAllQuestionsEntity> archiveListQuestions;

  List<ListquestionsGetAllAllUserEntity> allUser;
  int roleId;
  String author;
  String userName;
  bool isLoading;
  final List<String> buttonNavigateName;

  ListQuestionsState({
    required this.listQuestions,
    required this.archiveListQuestions,
    required this.roleId,
    required this.author,
    required this.allUser,
    required this.userName,
    required this.isLoading,
    required this.buttonNavigateName,
  });

  ListQuestionsState copyWith({
    ResultState<List<ListquestionsGetAllAllQuestionsEntity>>? listQuestions,
    List<ListquestionsGetAllAllQuestionsEntity>? archiveListQuestions,
    int? roleId,
    String? author,
    String? userName,
    bool? isLoading,
    List<ListquestionsGetAllAllUserEntity>? allUser,
    ListquestionsGetAllAllQuestionsEntity? selectQuestions,
    List<String>? buttonNavigateName,
  }) {
    return ListQuestionsState(
      listQuestions: listQuestions ?? this.listQuestions,
      archiveListQuestions: archiveListQuestions ?? this.archiveListQuestions,
      roleId: roleId ?? this.roleId,
      author: author ?? this.author,
      allUser: allUser ?? this.allUser,
      isLoading: isLoading ?? this.isLoading,
      userName: userName ?? this.userName,
      buttonNavigateName: buttonNavigateName ?? this.buttonNavigateName,
    );
  }
}
