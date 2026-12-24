import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/sales/domain/entity/sale.dart';
import 'package:stockscan/features/sales/domain/repositories/sale_repository.dart';

class AddSaleUsecase {
  final SaleRepository repository;
  AddSaleUsecase({required this.repository});
  Future<Either<Failure, Sale>> call(Sale sale) {
    return repository.addSale(sale);
  }
}
