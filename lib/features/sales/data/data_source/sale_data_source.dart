import 'dart:async';

import 'package:sqflite/sqflite.dart';
import 'package:stockscan/core/exception.dart';
import 'package:stockscan/core/local_data_base.dart';
import 'package:stockscan/core/theme/app_size.dart';
import 'package:stockscan/features/sales/data/model/sale_model.dart';

class SaleLocalDataSource {
  final DatabaseHelper databaseHelper = DatabaseHelper.instance;
  final table = "Sales";
  final Duration duration = Duration(seconds: AppSize.duration);
  Future<List<SaleModel>> getSales() async {
    try {
      final resposne = await databaseHelper.queryAll(table).timeout(duration);

      return resposne.map((e) => SaleModel.fromMapSql(e)).toList();
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } on DatabaseException catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }

  Future<SaleModel> addSales(SaleModel productsModel) async {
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

  Future<SaleModel> updateSales(SaleModel productsModel) async {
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

  Future<SaleModel> deleteSaless(SaleModel productsModel) async {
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
