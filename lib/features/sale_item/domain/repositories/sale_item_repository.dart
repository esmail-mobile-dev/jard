import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/sale_item/domain/entity/sale_item.dart';

abstract class SaleItemRepository {
  Future<Either<Failure, List<SaleItem>>> getSaleItem();
  Future<Either<Failure, SaleItem>> addSaleItem(SaleItem saleItem);
  Future<Either<Failure, SaleItem>> updateSaleItem(SaleItem saleItem);
  Future<Either<Failure, SaleItem>> deleteSaleItem(SaleItem saleItem);
}
