import 'dart:convert';

import 'package:ecommerce_app_api_26/core/api/endPoints.dart';
import 'package:ecommerce_app_api_26/core/storage/storage_helper.dart';
import 'package:ecommerce_app_api_26/features/profile/data/models/profileImage_model.dart';
import 'package:ecommerce_app_api_26/features/profile/data/models/profile_errorModel.dart';
import 'package:ecommerce_app_api_26/features/profile/data/models/profile_model.dart';
import 'package:http/http.dart' as http;

class ProfileApi {
  Future<ProfileModel> getProfile() async {
    Uri url = Uri.parse(EndPoints.baseUrl + EndPoints.profile);
    String? token = await StorageHelper.getToken();
    var response = await http.get(
      url,
      headers: {"Authorization": "Bearer $token"},
    );
    var json = jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      ProfileModel profileModel = ProfileModel.fromJson(json);
      return profileModel;
    } else {
      ProfileErrorModel erroeModel = ProfileErrorModel.fromJson(json);
      throw Exception(erroeModel.message);
    }
  }

  Future<String> uploadImage(String imagePath) async {
    Uri url = Uri.parse(EndPoints.baseUrl + EndPoints.upload);
    var request = http.MultipartRequest("POST", url);
    request.files.add(await http.MultipartFile.fromPath("file", imagePath));
    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var json = jsonDecode(responseBody);
    if (response.statusCode == 200 || response.statusCode == 201) {
      profileImageModel profileImage = profileImageModel.fromJson(json);
      return profileImage.location!;
    } else {
      ProfileErrorModel erroeModel = ProfileErrorModel.fromJson(json);
      throw Exception(erroeModel.message);
    }
  }
}
