import 'package:lean_production/network/until/result_state.dart';

import '../../../../../network/model/auth_commit_sms_code_entity.dart';

class SmsState {
  String phone;
  ResultState<AuthCommitSmsCodeEntity> sms;

  SmsState({
    required this.phone,
    required this.sms,
  });

  SmsState copyWith({
    String? phone,
    ResultState<AuthCommitSmsCodeEntity>? sms,
  }) {
    return SmsState(
      phone: phone ?? this.phone,
      sms: sms ?? this.sms,
    );
  }
}
