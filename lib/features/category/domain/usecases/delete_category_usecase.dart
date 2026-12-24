import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/category/domain/entity/category_entity.dart';
import 'package:stockscan/features/category/domain/repository/category_repo.dart';

class DeleteCategoryUsecase {
  final CategoryRepo repository;
  DeleteCategoryUsecase({required this.repository});
  Future<Either<Failure, CategoryEntity>> call(CategoryEntity category) {
    return repository.deleteCategory(category);
  }
}
