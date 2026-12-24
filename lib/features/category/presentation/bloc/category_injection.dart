import 'package:stockscan/core/injection_conatiiner.dart';
import 'package:stockscan/features/category/data/datastorage/category_local_data_source.dart';
import 'package:stockscan/features/category/data/repository/category_repo_imp.dart';
import 'package:stockscan/features/category/domain/repository/category_repo.dart';
import 'package:stockscan/features/category/domain/usecases/add_category_usecase.dart';
import 'package:stockscan/features/category/domain/usecases/delete_category_usecase.dart';
import 'package:stockscan/features/category/domain/usecases/get_category_usecase.dart';
import 'package:stockscan/features/category/presentation/bloc/category_cubit.dart';

Future<void> initialCategoryInjection() async {
  sl.registerLazySingleton<CategoryLocalDataSource>(
    () => CategoryLocalDataSource(),
  );

  sl.registerLazySingleton<CategoryRepo>(
    () =>
        CategoryRepoImp(categoryLocalDataSource: sl<CategoryLocalDataSource>()),
  );
  sl.registerLazySingleton<GetCategoryUsecase>(
    () => GetCategoryUsecase(repository: sl<CategoryRepo>()),
  );
  sl.registerLazySingleton<AddCategoryUsecase>(
    () => AddCategoryUsecase(repository: sl<CategoryRepo>()),
  );
  sl.registerLazySingleton<DeleteCategoryUsecase>(
    () => DeleteCategoryUsecase(repository: sl<CategoryRepo>()),
  );
  sl.registerFactory<CategoryCubit>(
    () => CategoryCubit(
      getCategoryUsecase: sl<GetCategoryUsecase>(),
      addCategoryUsecase: sl<AddCategoryUsecase>(),
      deleteCategoryUsecase: sl<DeleteCategoryUsecase>(),
    ),
  );
}
