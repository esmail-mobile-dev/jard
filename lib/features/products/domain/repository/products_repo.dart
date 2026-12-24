import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/products/domain/entity/products.dart';

abstract class ProductsRepo {
  Future<Either<Failure, List<Products>>> getProducts();
  Future<Either<Failure, Products>> addProducts(Products products);
  Future<Either<Failure, Products>> updateProducts(Products products);
  Future<Either<Failure, Products>> deleteProducts(Products products);
}
