import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/products/domain/entity/products.dart';
import 'package:stockscan/features/products/domain/repository/products_repo.dart';

class GetProductsUsecase {
  final ProductsRepo repository;
  GetProductsUsecase({required this.repository});
  Future<Either<Failure, List<Products>>> call() {
    return repository.getProducts();
  }
}
