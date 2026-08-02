import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/categories_api/categories_api.dart';
import 'category_states.dart';

class CategoryCubit extends Cubit<CategoryStates> {
  CategoryCubit() : super(CategoryInitialState());

  CategoriesApi categoriesApi = CategoriesApi();

  Future<void> getAllCategories() async {
    emit(CategoryLoadingState());

    try {
      final categories = await categoriesApi.getAllCategories();

      emit(CategorySuccessState(categories: categories));
    } catch (e) {
      emit(CategoryErrorState(errorMessage: e.toString()));
    }
  }
}
