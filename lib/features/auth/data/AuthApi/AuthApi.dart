import 'dart:convert';

import 'package:ecommerce_app_api_26/core/api/endPoints.dart';
import 'package:ecommerce_app_api_26/core/storage/storage_helper.dart';
import 'package:ecommerce_app_api_26/features/auth/data/Models/request/login_request.dart';
import 'package:ecommerce_app_api_26/features/auth/data/Models/request/signup_request.dart';
import 'package:ecommerce_app_api_26/features/auth/data/Models/response/errorModel.dart';
import 'package:ecommerce_app_api_26/features/auth/data/Models/response/token_model.dart';
import 'package:ecommerce_app_api_26/features/auth/data/Models/response/userModel.dart';
import 'package:http/http.dart' as http;

class AuthApi {
  Future<TokenModel> login({
    required String email,
    required String password,
  }) async {
    Uri url = Uri.parse(EndPoints.baseUrl + EndPoints.login);
    LoginRequestModel loginRequest = LoginRequestModel(
      email: email,
      password: password,
    );
    var response = await http.post(
      url,
      body: jsonEncode(loginRequest.toJson()),
      headers: {"Content-Type": "application/json"},
    );
    var responseBody = response.body;
    var json = jsonDecode(responseBody);
    if (response.statusCode == 201 || response.statusCode == 200) {
      TokenModel tokenModel = TokenModel.fromJson(json);
      StorageHelper.saveToken(tokenModel.accessToken!);
      return tokenModel;
    } else {
      ErrorModel errorModel = ErrorModel.fromJson(json);
      throw Exception(errorModel.message);
    }
  }

  Future<UserModel> signup({
    required String email,
    required String password,
    required String name,
  }) async {
    Uri url = Uri.parse(EndPoints.baseUrl + EndPoints.signUp);
    SignupRequestModel signupRequestModel = SignupRequestModel(
      name: name,
      email: email,
      password: password,
    );
    var response = await http.post(
      url,
      body: jsonEncode(signupRequestModel.toJson()),
      headers: {"Content-Type": "application/json"},
    );
    var responseBody = response.body;
    var json = jsonDecode(responseBody);
    if (response.statusCode == 201 || response.statusCode == 200) {
      UserModel userModel = UserModel.fromJson(json);
      return UserModel.fromJson(json);
    } else {
      ErrorModel errorModel = ErrorModel.fromJson(json);
      throw Exception(errorModel.message);
    }
  }
}
