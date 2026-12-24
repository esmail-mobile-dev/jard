import 'package:dartz/dartz.dart';
import 'package:stockscan/core/exception.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/sales/data/data_source/sale_data_source.dart';
import 'package:stockscan/features/sales/data/model/sale_model.dart';
import 'package:stockscan/features/sales/domain/entity/sale.dart';
import 'package:stockscan/features/sales/domain/repositories/sale_repository.dart';

class SaleRepositoryImp implements SaleRepository {
  final SaleLocalDataSource saleLocalDataSource;

  new({required this.saleLocalDataSource});

  @override
  Future<Either<Failure, Sale>> addSale(Sale sale) async {
    try {
      final model = SaleModel(
        id: sale.id,
        totalAmount: sale.totalAmount,
        updateAT: sale.updateAT,
      );

      final saleAdd = await saleLocalDataSource.addSales(model);

      return Right(saleAdd);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Sale>> deleteSale(Sale sale) async {
    try {
      final model = SaleModel(
        id: sale.id,
        totalAmount: sale.totalAmount,
        updateAT: sale.updateAT,
      );

      final saleDelete = await saleLocalDataSource.deleteSaless(model);

      return Right(saleDelete);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Sale>>> getSale() async {
    try {
      final sales = await saleLocalDataSource.getSales();

      return Right(sales);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Sale>> updateSale(Sale sale) async {
    try {
      final model = SaleModel(
        id: sale.id,
        totalAmount: sale.totalAmount,
        updateAT: sale.updateAT,
      );

      final saleUpdate = await saleLocalDataSource.updateSales(model);

      return Right(saleUpdate);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }
}
