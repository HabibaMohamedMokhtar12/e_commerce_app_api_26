import 'package:ecommerce_app_api_26/features/home/data/models/ProductsModel.dart';

abstract class ProductsStates {}

class ProductInitialState extends ProductsStates {}

class ProductLoadingState extends ProductsStates {}

class ProductSuccessState extends ProductsStates {
  List<ProductsModel> products;
  ProductSuccessState({required this.products});
}

class ProductErrorState extends ProductsStates {
  String errorMessage;
  ProductErrorState({required this.errorMessage});
}
