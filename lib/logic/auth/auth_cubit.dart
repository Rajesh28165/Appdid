import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/auth_services.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService authService;

  AuthCubit(this.authService) : super(AuthInitial());

  Future<void> signInWithGoogle() async {
    emit(AuthLoading());

    try {
      final user = await authService.signInWithGoogle();

      if (user != null) {
        emit(AuthSuccess(user));
      } else {
        emit(AuthFailure("User cancelled login"));
      }
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> signOut() async {
    await authService.signOut();
    emit(AuthLoggedOut());
  }
}