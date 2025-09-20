import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_bloc_state_management/bloc/auth_event.dart';
import 'package:login_bloc_state_management/bloc/auth_repository.dart';
import 'package:login_bloc_state_management/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  String _email = '';
  String _password = '';
  AuthBloc(this.authRepository) : super(AuthInitial()) {
    // when we update email
    on<EmailChanged>((event, emit) {
      _email = event.email.trim();
      if (state is AuthFail) emit(AuthInitial());
    });

    // when we update password

    on<PasswordChanged>((event, emit) {
      _password = event.password;
      if (state is AuthFail) emit(AuthInitial());
    });

    // Handle Login Submited

    on<LoginSubmitted>((event, emit) async {
      // Validation

      final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      if (_email.isEmpty || _password.isEmpty) {
        emit(AuthFail("Email and password can not be empty"));
        return;
      }
      if (!emailRegExp.hasMatch(_email)) {
        emit(AuthFail("Enter a valid Email"));
        return;
      }
      if (_password.length < 6) {
        emit(AuthFail("Password must be at least 6 characters"));
        return;
      }

      emit(AuthLoading());

      try {
        final success = await authRepository.authenticate(_email, _password);
        if (success) {
          emit(AuthSuccess());
        } else {
          emit(AuthFail("Invalid Email or Password"));
        }
      } catch (e) {
        emit(AuthFail("Something went to wrong. Try again"));
      }
    });
  }
}
