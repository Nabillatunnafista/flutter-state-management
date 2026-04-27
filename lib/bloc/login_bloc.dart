import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/login_repository.dart';
import '../utils/session_manager.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository repository;
  final SessionManager session = SessionManager();

  LoginBloc(this.repository) : super(LoginInitial()) {
    on<LoginSubmitted>((event, emit) async {
      emit(LoginLoading());
      try {
        final result = await repository.login(event.username, event.password);
        await session.saveToken(result.accessToken); // Simpan token ke HP
        emit(LoginSuccess(result));
      } catch (e) {
        emit(LoginFailure(e.toString()));
      }
    });

    on<LogoutRequested>((event, emit) async {
      await session.clearSession();
      emit(LoginInitial());
    });
  }
}