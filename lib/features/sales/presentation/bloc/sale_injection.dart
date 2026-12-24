import 'package:stockscan/core/injection_conatiiner.dart';
import 'package:stockscan/features/sales/data/data_source/sale_data_source.dart';
import 'package:stockscan/features/sales/data/repositories/sale_repository.dart';
import 'package:stockscan/features/sales/domain/repositories/sale_repository.dart';
import 'package:stockscan/features/sales/domain/usecase/add_sale_usecase.dart';
import 'package:stockscan/features/sales/domain/usecase/delet_sale_usecase.dart';
import 'package:stockscan/features/sales/domain/usecase/get_sale_usecase.dart';
import 'package:stockscan/features/sales/domain/usecase/update_sale_usecase.dart';
import 'package:stockscan/features/sales/presentation/bloc/sale_cubit.dart';

Future<void> initialSalesInjection() async {
  sl.registerLazySingleton<SaleLocalDataSource>(() => SaleLocalDataSource());

  sl.registerLazySingleton<SaleRepository>(
    () => SaleRepositoryImp(saleLocalDataSource: sl<SaleLocalDataSource>()),
  );
  sl.registerLazySingleton<GetSaleUsecase>(
    () => GetSaleUsecase(repository: sl<SaleRepository>()),
  );
  sl.registerLazySingleton<AddSaleUsecase>(
    () => AddSaleUsecase(repository: sl<SaleRepository>()),
  );
  sl.registerLazySingleton<UpdateSaleUsecase>(
    () => UpdateSaleUsecase(repository: sl<SaleRepository>()),
  );
  sl.registerLazySingleton<DeletSaleUsecase>(
    () => DeletSaleUsecase(repository: sl<SaleRepository>()),
  );

  sl.registerFactory<SaleCubit>(
    () => SaleCubit(
      getSaleUsecase: sl<GetSaleUsecase>(),
      addSaleUsecase: sl<AddSaleUsecase>(),
      updateSaleUsecase: sl<UpdateSaleUsecase>(),
      deletSaleUsecase: sl<DeletSaleUsecase>(),
    ),
  );
}
