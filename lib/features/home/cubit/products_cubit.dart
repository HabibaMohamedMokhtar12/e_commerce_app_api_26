import 'package:ecommerce_app_api_26/features/home/cubit/products_states.dart';
import 'package:ecommerce_app_api_26/features/home/data/models/ProductsModel.dart';
import 'package:ecommerce_app_api_26/features/home/data/products_api/products_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsCubit extends Cubit<ProductsStates> {
  ProductsCubit() : super(ProductInitialState());
  ProductsApi productsApi = ProductsApi();
  Future<void> getAllProducts() async {
    emit(ProductLoadingState());
    try {
      List<ProductsModel> products = await productsApi.getAllProducts();
      emit(ProductSuccessState(products: products));
    } catch (e) {
      emit(ProductErrorState(errorMessage: e.toString()));
    }
  }
}
