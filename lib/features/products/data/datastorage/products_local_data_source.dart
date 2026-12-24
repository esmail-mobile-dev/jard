import 'dart:async';

import 'package:sqflite/sqflite.dart';
import 'package:stockscan/core/exception.dart';
import 'package:stockscan/core/local_data_base.dart';
import 'package:stockscan/core/theme/app_size.dart';
import 'package:stockscan/features/products/data/model/products_model.dart';

class ProductsLocalDataSource {
  final DatabaseHelper databaseHelper = DatabaseHelper.instance;
  final table = "Products";
  final Duration duration = Duration(seconds: AppSize.duration);
  Future<List<ProductsModel>> getProducts() async {
    try {
      final resposne = await databaseHelper.queryAll(table).timeout(duration);

      return resposne.map((e) => ProductsModel.fromMapSql(e)).toList();
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } on DatabaseException catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }

  Future<ProductsModel> addProducts(ProductsModel productsModel) async {
    try {
      await databaseHelper
          .insert(table, productsModel.toMapSql())
          .timeout(duration);

      return productsModel;
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }

  Future<ProductsModel> updateProducts(ProductsModel productsModel) async {
    try {
      await databaseHelper
          .update(table, productsModel.toMapSql(), productsModel.id)
          .timeout(duration);

      return productsModel;
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }

  Future<ProductsModel> deleteProducts(ProductsModel productsModel) async {
    try {
      await databaseHelper.delete(table, productsModel.id).timeout(duration);

      return productsModel;
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }
}
