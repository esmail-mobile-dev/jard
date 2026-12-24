import 'package:get_it/get_it.dart';
import 'package:stockscan/core/sharedprefrenceservice.dart';
import 'package:stockscan/features/category/presentation/bloc/category_injection.dart';
import 'package:stockscan/features/products/presentation/bloc/products_injection.dart';
import 'package:stockscan/features/sale_item/presentation/bloc/sale_item_injection.dart';
import 'package:stockscan/features/sales/presentation/bloc/sale_injection.dart';

final sl = GetIt.instance;
Future<void> initialInjection() async {
  await initialCategoryInjection();
  await initialProductsInjection();
  await initialSalesInjection();
  await initialSaleItemsInjection();
  await initialSharedPrefrenceInjection();
}
