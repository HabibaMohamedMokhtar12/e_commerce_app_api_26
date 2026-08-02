import 'package:ecommerce_app_api_26/features/auth/cubit/auth_states.dart';
import 'package:ecommerce_app_api_26/features/auth/data/AuthApi/AuthApi.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthStates> {
  AuthCubit() : super(AuthInitialState());

  AuthApi authApi = AuthApi();
  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());

    try {
      final user = await authApi.signup(
        name: name,
        email: email,
        password: password,
      );

      emit(SignupSuccessState(user: user));
    } catch (e) {
      emit(AuthErrorState(errorMessage: e.toString()));
    }
  }

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoadingState());

    try {
      final token = await authApi.login(email: email, password: password);

      emit(AuthSuccessState(token: token));
    } catch (e) {
      emit(AuthErrorState(errorMessage: e.toString()));
    }
  }
}
