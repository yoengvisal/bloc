import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState.initial()) {
    on<LoginUsernameChanged>((event, emit) {
      emit(state.copyWith(
        username: event.username,
        isUsernameValid: event.username.isNotEmpty,
        isFailure: false,
        errorMessage: null,
      ));
    });
    on<LoginPasswordChanged>((event, emit) {
      emit(state.copyWith(
        password: event.password,
        isPasswordValid: event.password.length >= 6,
        isFailure: false,
        errorMessage: null,
      ));
    });
    on<LoginSubmitted>((event, emit) {
      final isUsernameValid = state.username.isNotEmpty;
      final isPasswordValid = state.password.length >= 6;
      if (!isUsernameValid || !isPasswordValid) {
        emit(state.copyWith(
          isUsernameValid: isUsernameValid,
          isPasswordValid: isPasswordValid,
          isFailure: true,
          errorMessage: 'Invalid username or password',
        ));
        return;
      }
      emit(state.copyWith(isSubmitting: true, isFailure: false, errorMessage: null));
      // Simulate login delay
      Future.delayed(const Duration(seconds: 1), () {
        emit(state.copyWith(isSubmitting: false, isSuccess: true));
      });
    });
  }
}
