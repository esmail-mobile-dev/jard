import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/sale_item/domain/entity/sale_item.dart';
import 'package:stockscan/features/sale_item/domain/repositories/sale_item_repository.dart';

class AddSaleItemUsecase {
  final SaleItemRepository repository;
  AddSaleItemUsecase({required this.repository});
  Future<Either<Failure, SaleItem>> call(SaleItem sale) {
    return repository.addSaleItem(sale);
  }
}
