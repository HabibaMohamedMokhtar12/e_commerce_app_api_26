import 'dart:convert';

import 'package:ecommerce_app_api_26/features/home/data/models/ProductsModel.dart';
import 'package:http/http.dart' as http;

import '../../../../core/api/endPoints.dart';

class ProductsApi {
  Future<List<ProductsModel>> getAllProducts() async {
    Uri url = Uri.parse(EndPoints.baseUrl + EndPoints.allProducts);
    var response = await http.get(url);
    var json = jsonDecode(response.body) as List;
    List<ProductsModel> products = json.map((element) {
      return ProductsModel.fromJson(element);
    }).toList();
    return products;
  }

  Future<List<ProductsModel>> getProductsByCategories(int categoryId) async {
    Uri url = Uri.parse(
      EndPoints.baseUrl + EndPoints.allProducts + "?categoryId=$categoryId",
    );
    var response = await http.get(url);
    var json = jsonDecode(response.body) as List;
    List<ProductsModel> products = json.map((element) {
      return ProductsModel.fromJson(element);
    }).toList();
    return products;
  }
}
