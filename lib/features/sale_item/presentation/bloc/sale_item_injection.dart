import 'package:stockscan/core/injection_conatiiner.dart';

import 'package:stockscan/features/sale_item/data/data_source/sale_item_data_source.dart';
import 'package:stockscan/features/sale_item/data/repositories/sale_item_repository.dart';
import 'package:stockscan/features/sale_item/domain/repositories/sale_item_repository.dart';
import 'package:stockscan/features/sale_item/domain/usecase/usecase/add_sale_item_usecase.dart';
import 'package:stockscan/features/sale_item/domain/usecase/usecase/delet_sale_item_usecase.dart';
import 'package:stockscan/features/sale_item/domain/usecase/usecase/get_sale_item_usecase.dart';
import 'package:stockscan/features/sale_item/domain/usecase/usecase/update_sale_item_usecase.dart';
import 'package:stockscan/features/sale_item/presentation/bloc/sale_item_cubit.dart';

Future<void> initialSaleItemsInjection() async {
  sl.registerLazySingleton<SaleItemLocalDataSource>(
    () => SaleItemLocalDataSource(),
  );

  sl.registerLazySingleton<SaleItemRepository>(
    () => SaleItemRepositoryImp(
      saleItemLocalDataSource: sl<SaleItemLocalDataSource>(),
    ),
  );
  sl.registerLazySingleton<GetSaleItemUsecase>(
    () => GetSaleItemUsecase(repository: sl<SaleItemRepository>()),
  );
  sl.registerLazySingleton<AddSaleItemUsecase>(
    () => AddSaleItemUsecase(repository: sl<SaleItemRepository>()),
  );
  sl.registerLazySingleton<UpdateSaleItemUsecase>(
    () => UpdateSaleItemUsecase(repository: sl<SaleItemRepository>()),
  );
  sl.registerLazySingleton<DeletSaleItemUsecase>(
    () => DeletSaleItemUsecase(repository: sl<SaleItemRepository>()),
  );

  sl.registerFactory<SaleItemCubit>(
    () => SaleItemCubit(
      getSaleItemUsecase: sl<GetSaleItemUsecase>(),
      addSaleItemUsecase: sl<AddSaleItemUsecase>(),
      updateSaleItemUsecase: sl<UpdateSaleItemUsecase>(),
      deletSaleItemUsecase: sl<DeletSaleItemUsecase>(),
    ),
  );
}
