import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../global.dart';
import '../../../common/widgets/flutter_toast.dart';
import 'pin_state.dart';

class PinCubit extends Cubit<PinState> {
  PinCubit() : super(PinState(auth: false));

  bool firstAuth = false;

  validPin(String pin) async {
    if (pin.toString().length == 4) {
      String oldPin =
          (await Global.secureStorageService.readSecureData("pin")).toString();

      if (oldPin != "null") {
        if (oldPin == pin) {
          emit(state.copyWith(auth: true));
        } else if (firstAuth) {
          await Global.secureStorageService.deleteSecureData("pin");
          toastInfo(msg: "Пинкоды не совпадают \nПридумайте заново");
        } else {
          toastInfo(msg: "Пинкод не подошел");
        }
      } else {
        Global.secureStorageService.writeSecureData("pin", pin);
        toastInfo(msg: "Повторите пинкод");
        firstAuth = true;
      }
    } else {
      toastInfo(msg: "Введен не полный пинкод");
    }
  }
}
