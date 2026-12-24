import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/features/category/domain/entity/category_entity.dart';
import 'package:stockscan/features/category/domain/usecases/add_category_usecase.dart';
import 'package:stockscan/features/category/domain/usecases/delete_category_usecase.dart';
import 'package:stockscan/features/category/domain/usecases/get_category_usecase.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit({
    required this.getCategoryUsecase,
    required this.addCategoryUsecase,
    required this.deleteCategoryUsecase,
  }) : super(CategoryState(loading: false, categories: [], error: null));
  final GetCategoryUsecase getCategoryUsecase;
  final AddCategoryUsecase addCategoryUsecase;
  final DeleteCategoryUsecase deleteCategoryUsecase;

  Future<void> getCategory() async {
    emit(state.copyWith(loading: true));

    final result = await getCategoryUsecase();

    result.fold(
      (l) {
        emit(state.copyWith(loading: false, error: l.message));
      },
      (r) {
        emit(state.copyWith(loading: false, categories: r));
      },
    );
  }

  Future<void> addCategory(CategoryEntity category) async {
    emit(state.copyWith(loading: true));
    final result = await addCategoryUsecase(category);
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(
        state.copyWith(loading: false, categories: [...state.categories, r]),
      ),
    );
  }

  Future<void> deleteCategory(CategoryEntity category) async {
    emit(state.copyWith(loading: true));
    final result = await deleteCategoryUsecase(category);
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(
        state.copyWith(
          loading: false,
          categories: state.categories
              .where((element) => element.id != r.id)
              .toList(),
        ),
      ),
    );
  }
}

class CategoryState {
  final bool loading;
  final List<CategoryEntity> categories;
  final String? error;

  new({required this.loading, required this.categories, required this.error});
  CategoryState copyWith({
    bool? loading,
    List<CategoryEntity>? categories,
    String? error,
  }) {
    return CategoryState(
      loading: loading ?? this.loading,
      categories: categories ?? this.categories,
      error: error ?? this.error,
    );
  }
}
