import 'dart:async';

import 'package:sqflite/sqflite.dart';
import 'package:stockscan/core/exception.dart';
import 'package:stockscan/core/local_data_base.dart';
import 'package:stockscan/core/theme/app_size.dart';
import 'package:stockscan/features/category/data/model/category_model.dart';

class CategoryLocalDataSource {
  final DatabaseHelper databaseHelper = DatabaseHelper.instance;
  final table = "Category";
  final Duration duration = Duration(seconds: AppSize.duration);
  Future<List<CategoryModel>> getCategory() async {
    try {
      final resposne = await databaseHelper.queryAll(table).timeout(duration);

      return resposne.map((e) => CategoryModel.fromMapSql(e)).toList();
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } on DatabaseException catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }

  Future<CategoryModel> addCategory(CategoryModel categoryModel) async {
    try {
      await databaseHelper
          .insert(table, categoryModel.toMapSql())
          .timeout(duration);

      return categoryModel;
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }

  Future<CategoryModel> deleteCategory(CategoryModel categoryModel) async {
    try {
      await databaseHelper.delete(table, categoryModel.id).timeout(duration);
      return categoryModel;
    } on TimeoutException {
      throw RequestTimeExeption(message: 'local time out');
    } catch (e) {
      throw CachExeption(message: 'local cach${e.toString()}');
    }
  }
}
