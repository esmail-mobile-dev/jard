import 'package:dartz/dartz.dart';
import 'package:stockscan/core/exception.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/category/data/datastorage/category_local_data_source.dart';
import 'package:stockscan/features/category/data/model/category_model.dart';
import 'package:stockscan/features/category/domain/entity/category_entity.dart';
import 'package:stockscan/features/category/domain/repository/category_repo.dart';
import 'package:uuid/uuid.dart';

class CategoryRepoImp implements CategoryRepo {
  final CategoryLocalDataSource categoryLocalDataSource;

  new({required this.categoryLocalDataSource});
  @override
  Future<Either<Failure, CategoryEntity>> addCategory(
    CategoryEntity category,
  ) async {
    try {
      final id = Uuid();
      final model = CategoryModel(
        id: id.v4(),
        creatAt: category.creatAt,
        name: category.name,
      );

      final categoryAdd = await categoryLocalDataSource.addCategory(model);

      return Right(categoryAdd);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, CategoryEntity>> deleteCategory(
    CategoryEntity category,
  ) async {
    try {
      final model = CategoryModel(
        id: category.id,
        creatAt: category.creatAt,
        name: category.name,
      );

      final response = await categoryLocalDataSource.deleteCategory(model);

      return Right(response);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<CategoryEntity>>> getCategory() async {
    try {
      final categoryAdd = await categoryLocalDataSource.getCategory();

      return Right(categoryAdd);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }
}
