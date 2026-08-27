import 'package:lean_production/network/until/result_state.dart';

class PhoneState {
  bool auth;
  ResultState<String> phoneNumber;

  PhoneState({
    required this.auth,
    required this.phoneNumber,
  });

  PhoneState copyWith({
    bool? auth,
    ResultState<String>? phoneNumber,
  }) {
    return PhoneState(
      auth: auth ?? this.auth,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }
}
