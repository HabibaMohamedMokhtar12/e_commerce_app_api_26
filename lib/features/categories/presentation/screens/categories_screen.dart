import 'package:ecommerce_app_api_26/features/categories/cubit/category_cubit.dart';
import 'package:ecommerce_app_api_26/features/categories/cubit/category_states.dart';
import 'package:ecommerce_app_api_26/features/categories/data/categories_api/categories_api.dart';
import 'package:ecommerce_app_api_26/features/categories/data/models/categories_model.dart';
import 'package:ecommerce_app_api_26/features/categories/presentation/screens/category_products.dart';
import 'package:ecommerce_app_api_26/features/categories/presentation/widgets/category_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => CategoryCubit()..getAllCategories(),
      child: BlocBuilder<CategoryCubit, CategoryStates>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.grey.shade50,
            appBar: AppBar(
              title: const Text(
                'Categories',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              backgroundColor: Colors.white,
              elevation: 0,
              centerTitle: true,
            ),
            body: Builder(
              builder: (context) {
                if (state is CategoryLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is CategoryErrorState) {
                  return Center(child: Text(state.errorMessage));
                }

                if (state is CategorySuccessState) {
                  return GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 1.1,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                    itemCount: state.categories.length,
                    itemBuilder: (context, index) {
                      final category = state.categories[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  CategoryProducts(id: category.id ?? 1),
                            ),
                          );
                        },
                        child: CategoryCard(
                          id: category.id,
                          name: category.name,
                          imageUrl: category.image,
                        ),
                      );
                    },
                  );
                }

                return const SizedBox();
              },
            ),
          );
        },
      ),
    );
  }
}
