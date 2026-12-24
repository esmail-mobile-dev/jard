import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/products/domain/entity/products.dart';
import 'package:stockscan/features/products/domain/repository/products_repo.dart';

class DeletProductsUsecase {
  final ProductsRepo repository;
  DeletProductsUsecase({required this.repository});
  Future<Either<Failure, Products>> call(Products products) {
    return repository.deleteProducts(products);
  }
}
