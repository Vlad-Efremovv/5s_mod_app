class PinState {
  bool auth;

  PinState({required this.auth});

  PinState copyWith({bool? auth}) {
    return PinState(auth: auth ?? this.auth);
  }
}
