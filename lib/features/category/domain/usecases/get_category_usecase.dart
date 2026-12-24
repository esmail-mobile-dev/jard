import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/category/domain/entity/category_entity.dart';
import 'package:stockscan/features/category/domain/repository/category_repo.dart';

class GetCategoryUsecase {
  final CategoryRepo repository;
  GetCategoryUsecase({required this.repository});
  Future<Either<Failure, List<CategoryEntity>>> call() {
    return repository.getCategory();
  }
}
