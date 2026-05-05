import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/api/endPoints.dart';
import '../models/categories_model.dart';

class CategoriesApi {
  Future<List<CategoriesModel>> getAllCategories() async {
    Uri url = Uri.parse(EndPoints.baseUrl + EndPoints.allCategories);

    var response = await http.get(url);
    List<dynamic> json = jsonDecode(response.body) as List;
    List<CategoriesModel> categories = json.map((element) {
      return CategoriesModel.fromJson(element);
    }).toList();
    return categories;
  }
}
