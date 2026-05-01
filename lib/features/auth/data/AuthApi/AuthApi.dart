import 'dart:convert';

import 'package:ecommerce_app_api_26/core/api/endPoints.dart';
import 'package:ecommerce_app_api_26/features/auth/data/Models/errorModel.dart';
import 'package:ecommerce_app_api_26/features/auth/data/Models/token_model.dart';
import 'package:ecommerce_app_api_26/features/auth/data/Models/userModel.dart';
import 'package:http/http.dart' as http;

class AuthApi {
  static const String defaultAvatar = "https://i.pravatar.cc/300";
  login({required String email, required String password}) async {
    Uri url = Uri.parse(EndPoints.baseUrl + EndPoints.login);
    Map<String, dynamic> RequestBody = {
      ApiKeys.email: email,
      ApiKeys.password: password,
    };
    var response = await http.post(
      url,
      body: jsonEncode(RequestBody),
      headers: {"Content-Type": "application/json"},
    );
    var responseBody = response.body;
    var json = jsonDecode(responseBody);
    if (response.statusCode == 201 || response.statusCode == 200) {
      TokenModel tokenModel = TokenModel.fromJson(json);
      return tokenModel;
    } else {
      ErrorModel errorModel = ErrorModel.fromJson(json);
      throw Exception(errorModel.message);
    }
  }

  signup({
    required String name,
    required String email,
    required String password,
  }) async {
    Uri url = Uri.parse(EndPoints.baseUrl + EndPoints.signUp);
    Map<String, dynamic> RequestBody = {
      ApiKeys.name: name,
      ApiKeys.email: email,
      ApiKeys.password: password,
      ApiKeys.avatar: defaultAvatar,
    };
    var response = await http.post(
      url,
      body: jsonEncode(RequestBody),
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
