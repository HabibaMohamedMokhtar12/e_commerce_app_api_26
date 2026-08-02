import 'package:ecommerce_app_api_26/features/auth/data/Models/response/token_model.dart';

import '../data/Models/response/userModel.dart';

abstract class AuthStates {}

class AuthInitialState extends AuthStates {}

class AuthLoadingState extends AuthStates {}

class AuthSuccessState extends AuthStates {
  TokenModel token;
  AuthSuccessState({required this.token});
}

class AuthErrorState extends AuthStates {
  String errorMessage;

  AuthErrorState({required this.errorMessage});
}

class SignupSuccessState extends AuthStates {
  UserModel user;

  SignupSuccessState({required this.user});
}
