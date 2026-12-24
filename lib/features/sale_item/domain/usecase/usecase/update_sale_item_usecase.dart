import 'package:dartz/dartz.dart';
import 'package:stockscan/core/faiilure.dart';
import 'package:stockscan/features/sale_item/domain/entity/sale_item.dart';
import 'package:stockscan/features/sale_item/domain/repositories/sale_item_repository.dart';

class UpdateSaleItemUsecase {
  final SaleItemRepository repository;
  UpdateSaleItemUsecase({required this.repository});
  Future<Either<Failure, SaleItem>> call(SaleItem sale) {
    return repository.updateSaleItem(sale);
  }
}
