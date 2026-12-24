import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/sale_item/domain/entity/sale_item.dart';
import 'package:stockscan/features/sale_item/domain/repositories/sale_item_repository.dart';

class GetSaleItemUsecase {
  final SaleItemRepository repository;
  GetSaleItemUsecase({required this.repository});
  Future<Either<Failure, List<SaleItem>>> call() {
    return repository.getSaleItem();
  }
}
