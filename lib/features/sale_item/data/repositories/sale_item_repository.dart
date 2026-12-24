import 'package:dartz/dartz.dart';
import 'package:stockscan/core/exception.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/sale_item/data/data_source/sale_item_data_source.dart';
import 'package:stockscan/features/sale_item/data/model/sale_item_model.dart';
import 'package:stockscan/features/sale_item/domain/repositories/sale_item_repository.dart';
import 'package:stockscan/features/sale_item/domain/entity/sale_item.dart';

class SaleItemRepositoryImp implements SaleItemRepository {
  final SaleItemLocalDataSource saleItemLocalDataSource;

  new({required this.saleItemLocalDataSource});

  @override
  Future<Either<Failure, List<SaleItem>>> getSaleItem() async {
    try {
      final sales = await saleItemLocalDataSource.getSaleItems();

      return Right(sales);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, SaleItem>> addSaleItem(SaleItem saleItem) async {
    try {
      final model = SaleItemModel(
        id: saleItem.id,
        saleID: saleItem.saleID,
        productID: saleItem.productID,
        productName: saleItem.productName,
        quantity: saleItem.quantity,
        unitPrice: saleItem.unitPrice,
        subTotal: saleItem.subTotal,
      );

      final saleAdd = await saleItemLocalDataSource.addSaleItem(model);

      return Right(saleAdd);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, SaleItem>> deleteSaleItem(SaleItem saleItem) async {
    try {
      final model = SaleItemModel(
        id: saleItem.id,
        saleID: saleItem.saleID,
        productID: saleItem.productID,
        productName: saleItem.productName,
        quantity: saleItem.quantity,
        unitPrice: saleItem.unitPrice,
        subTotal: saleItem.subTotal,
      );

      final saleAdd = await saleItemLocalDataSource.deleteSaleItem(model);

      return Right(saleAdd);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, SaleItem>> updateSaleItem(SaleItem saleItem) async {
    try {
      final model = SaleItemModel(
        id: saleItem.id,
        saleID: saleItem.saleID,
        productID: saleItem.productID,
        productName: saleItem.productName,
        quantity: saleItem.quantity,
        unitPrice: saleItem.unitPrice,
        subTotal: saleItem.subTotal,
      );

      final saleAdd = await saleItemLocalDataSource.updateSaleItme(model);

      return Right(saleAdd);
    } on RequestTimeExeption catch (e) {
      return Left(RequetsTimeFailure(e.message));
    } on CachExeption catch (e) {
      return Left(CachFailure(e.message));
    }
  }
}
