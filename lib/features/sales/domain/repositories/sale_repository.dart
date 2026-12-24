import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/sales/domain/entity/sale.dart';

abstract class SaleRepository {
  Future<Either<Failure, List<Sale>>> getSale();
  Future<Either<Failure, Sale>> addSale(Sale sale);
  Future<Either<Failure, Sale>> updateSale(Sale sale);
  Future<Either<Failure, Sale>> deleteSale(Sale sale);
}
