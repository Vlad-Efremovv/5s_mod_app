import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../network/api/support.dart';
import '../../../../network/until/result_state.dart';
import 'support_state.dart';

class SupportCubit extends Cubit<SupportState> {
  SupportCubit() : super(const SupportState(allReport: ResultState.idle()));

  load() async {
    emit(state.copyWith(allReport: ResultState.loading()));

    final result = await ApiClientSupport().getSupport();

    result.when(success: (data) {
      emit(state.copyWith(allReport: ResultState.data(data.allReport ?? [])));
    }, fail: (error) {
      print(error);
      emit(state.copyWith(allReport: ResultState.error(error)));
    });
  }

  newReport(String reportTxt) async {
    state.allReport.when(
      idle: () {},
      loading: () {},
      error: (err) {},
      data: (data) async {
        // final list = data;
        //
        // // final usersGUID =
        // //     (await Global.secureStorageService.readSecureData("dsf"))
        // //         .toString();
        //
        // list.add(SupportMyReportAllReportEntity(
        //     id: list[data.length - 1].id + 1,
        //     createdAt: DateTime.now().add(hours(3)).toString(),
        //     feedbackAt: null,
        //     report: reportTxt,
        //     feedback: null,
        //     usersGUID:
        //         (await Global.secureStorageService.readSecureData("GUID"))
        //             .toString()));
        //
        // emit(state.copyWith(allReport: ResultState.data(list)));

        final result = await ApiClientSupport().postGeneral(reportTxt);

        result.when(success: (data) {
          emit(state.copyWith(
              allReport: ResultState.data(data.allReport ?? [])));
        }, fail: (error) {
          print(error);
          emit(state.copyWith(allReport: ResultState.error(error)));
        });
      },
    );
  }
}
