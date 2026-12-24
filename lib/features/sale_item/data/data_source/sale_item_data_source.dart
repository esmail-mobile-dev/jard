import 'dart:async';

import 'package:sqflite/sqflite.dart';
import 'package:stockscan/core/exception.dart';
import 'package:stockscan/core/local_data_base.dart';
import 'package:stockscan/core/theme/app_size.dart';
import 'package:stockscan/features/sale_item/data/model/sale_item_model.dart';

class SaleItemLocalDataSource {
  final DatabaseHelper databaseHelper = DatabaseHelper.instance;
  final table = "SaleItem";
  final Duration duration = Duration(seconds: AppSize.duration);
  Future<List<SaleItemModel>> getSaleItems() async {
    try {
      final resposne = await databaseHelper.queryAll(table).timeout(duration);

      return resposne.map((e) => SaleItemModel.fromMapSql(e)).toList();
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } on DatabaseException catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }

  Future<SaleItemModel> addSaleItem(SaleItemModel saleItemModel) async {
    try {
      await databaseHelper
          .insert(table, saleItemModel.toMapSql())
          .timeout(duration);

      return saleItemModel;
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }

  Future<SaleItemModel> updateSaleItme(SaleItemModel saleItemModel) async {
    try {
      await databaseHelper
          .update(table, saleItemModel.toMapSql(), saleItemModel.id)
          .timeout(duration);

      return saleItemModel;
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }

  Future<SaleItemModel> deleteSaleItem(SaleItemModel saleItemModel) async {
    try {
      await databaseHelper.delete(table, saleItemModel.id).timeout(duration);

      return saleItemModel;
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }
}
