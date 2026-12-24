import 'package:dartz/dartz.dart';
import 'package:stockscan/core/exception.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/products/data/datastorage/products_local_data_source.dart';
import 'package:stockscan/features/products/data/model/products_model.dart';
import 'package:stockscan/features/products/domain/entity/products.dart';
import 'package:stockscan/features/products/domain/repository/products_repo.dart';
import 'package:uuid/uuid.dart';

class ProductsRepoImp implements ProductsRepo {
  final ProductsLocalDataSource productsLocalDataSource;

  new({required this.productsLocalDataSource});
  @override
  Future<Either<Failure, Products>> addProducts(Products products) async {
    try {
      final id = Uuid();

      final model = ProductsModel(
        id: id.v4(),
        name: products.name,
        categoryID: products.categoryID,
        barcode: products.barcode,
        purechasePrice: products.purechasePrice,
        sellingPrice: products.sellingPrice,
        quantity: products.quantity,
        picesPerCarton: products.picesPerCarton,
        creatAt: products.creatAt,
        updateAT: products.updateAT,
        productUnit: products.productUnit,
      );

      final productsAdd = await productsLocalDataSource.addProducts(model);

      return Right(productsAdd);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Products>> updateProducts(Products products) async {
    try {
      final model = ProductsModel(
        id: products.id,
        name: products.name,
        categoryID: products.categoryID,
        barcode: products.barcode,
        purechasePrice: products.purechasePrice,
        sellingPrice: products.sellingPrice,
        quantity: products.quantity,
        picesPerCarton: products.picesPerCarton,
        creatAt: products.creatAt,
        updateAT: products.updateAT,
        productUnit: products.productUnit,
      );

      final productsAdd = await productsLocalDataSource.updateProducts(model);

      return Right(productsAdd);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Products>> deleteProducts(Products products) async {
    try {
      final model = ProductsModel(
        id: products.id,
        name: products.name,
        categoryID: products.categoryID,
        barcode: products.barcode,
        purechasePrice: products.purechasePrice,
        sellingPrice: products.sellingPrice,
        quantity: products.quantity,
        picesPerCarton: products.picesPerCarton,
        creatAt: products.creatAt,
        updateAT: products.updateAT,
        productUnit: products.productUnit,
      );

      final productsAdd = await productsLocalDataSource.deleteProducts(model);

      return Right(productsAdd);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Products>>> getProducts() async {
    try {
      final productsAdd = await productsLocalDataSource.getProducts();

      return Right(productsAdd);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }
}
