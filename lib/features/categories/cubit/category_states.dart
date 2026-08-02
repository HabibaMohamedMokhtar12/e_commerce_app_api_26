import 'package:ecommerce_app_api_26/features/categories/data/models/categories_model.dart';

abstract class CategoryStates {}

class CategoryInitialState extends CategoryStates {}

class CategoryLoadingState extends CategoryStates {}

class CategorySuccessState extends CategoryStates {
  List<CategoriesModel> categories;

  CategorySuccessState({required this.categories});
}

class CategoryErrorState extends CategoryStates {
  String errorMessage;

  CategoryErrorState({required this.errorMessage});
}
