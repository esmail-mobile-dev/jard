import 'package:stockscan/core/injection_conatiiner.dart';
import 'package:stockscan/features/products/data/datastorage/products_local_data_source.dart';
import 'package:stockscan/features/products/data/repository/products_repo_imp.dart';
import 'package:stockscan/features/products/domain/repository/products_repo.dart';
import 'package:stockscan/features/products/domain/usecases/add_products_usecase.dart';
import 'package:stockscan/features/products/domain/usecases/delet_products_usecase.dart';
import 'package:stockscan/features/products/domain/usecases/get_products_usecase.dart';
import 'package:stockscan/features/products/domain/usecases/update_products_usecase.dart';
import 'package:stockscan/features/products/presentation/bloc/products_cubit.dart';

Future<void> initialProductsInjection() async {
  sl.registerLazySingleton<ProductsLocalDataSource>(
    () => ProductsLocalDataSource(),
  );

  sl.registerLazySingleton<ProductsRepo>(
    () =>
        ProductsRepoImp(productsLocalDataSource: sl<ProductsLocalDataSource>()),
  );
  sl.registerLazySingleton<GetProductsUsecase>(
    () => GetProductsUsecase(repository: sl<ProductsRepo>()),
  );
  sl.registerLazySingleton<AddProductsUsecase>(
    () => AddProductsUsecase(repository: sl<ProductsRepo>()),
  );
  sl.registerLazySingleton<UpdateProductsUsecase>(
    () => UpdateProductsUsecase(repository: sl<ProductsRepo>()),
  );
  sl.registerLazySingleton<DeletProductsUsecase>(
    () => DeletProductsUsecase(repository: sl<ProductsRepo>()),
  );

  sl.registerFactory<ProductsCubit>(
    () => ProductsCubit(
      getProductsUsecase: sl<GetProductsUsecase>(),
      addProductsUsecase: sl<AddProductsUsecase>(),
      updateProductsUsecase: sl<UpdateProductsUsecase>(),
      deletProductsUsecase: sl<DeletProductsUsecase>(),
    ),
  );
}
