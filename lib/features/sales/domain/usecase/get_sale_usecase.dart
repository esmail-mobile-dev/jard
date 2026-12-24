import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/sales/domain/entity/sale.dart';
import 'package:stockscan/features/sales/domain/repositories/sale_repository.dart';

class GetSaleUsecase {
  final SaleRepository repository;
  GetSaleUsecase({required this.repository});
  Future<Either<Failure, List<Sale>>> call() {
    return repository.getSale();
  }
}
