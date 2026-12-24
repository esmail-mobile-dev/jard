import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/features/products/domain/entity/products.dart';
import 'package:stockscan/features/products/domain/usecases/add_products_usecase.dart';
import 'package:stockscan/features/products/domain/usecases/delet_products_usecase.dart';
import 'package:stockscan/features/products/domain/usecases/get_products_usecase.dart';
import 'package:stockscan/features/products/domain/usecases/update_products_usecase.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit({
    required this.getProductsUsecase,
    required this.addProductsUsecase,
    required this.updateProductsUsecase,
    required this.deletProductsUsecase,
  }) : super(ProductsState(loading: false, products: [], error: ''));
  final GetProductsUsecase getProductsUsecase;
  final AddProductsUsecase addProductsUsecase;
  final UpdateProductsUsecase updateProductsUsecase;
  final DeletProductsUsecase deletProductsUsecase;

  Future<void> getProducts() async {
    emit(state.copyWith(loading: true));
    final result = await getProductsUsecase();
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(state.copyWith(loading: false, products: r)),
    );
  }

  Future<void> addproducts(Products products) async {
    emit(state.copyWith(loading: true));
    final result = await addProductsUsecase(products);
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(
        state.copyWith(loading: false, products: [...state.products, r]),
      ),
    );
  }

  Future<void> updateproducts(Products products) async {
    emit(state.copyWith(loading: true));
    final result = await updateProductsUsecase(products);
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(
        state.copyWith(
          loading: false,
          products: state.products.map((e) {
            if (e.id == r.id) {
              return r;
            }
            return e;
          }).toList(),
        ),
      ),
    );
  }

  Future<void> deleteproducts(Products products) async {
    emit(state.copyWith(loading: true));
    final result = await deletProductsUsecase(products);
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(
        state.copyWith(
          loading: false,
          products: state.products
              .where((element) => element.id != r.id)
              .toList(),
        ),
      ),
    );
  }
}

class ProductsState {
  final bool loading;
  final List<Products> products;
  final String error;

  new({required this.loading, required this.products, required this.error});
  ProductsState copyWith({
    bool? loading,
    List<Products>? products,
    String? error,
  }) {
    return ProductsState(
      loading: loading ?? this.loading,
      products: products ?? this.products,
      error: error ?? this.error,
    );
  }
}
