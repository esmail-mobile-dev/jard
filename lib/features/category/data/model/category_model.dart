import 'package:stockscan/features/category/domain/entity/category_entity.dart';

class CategoryModel extends CategoryEntity {
  new({required super.id, required super.creatAt, required super.name});

  CategoryModel copyWith({String? id, String? name, DateTime? creatAt}) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      creatAt: creatAt ?? this.creatAt,
    );
  }

  Map<String, dynamic> toMapSql() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'creatAt': creatAt.toIso8601String(),
    };
  }

  factory CategoryModel.fromMapSql(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] as String,
      name: map['name'] as String,

      creatAt: DateTime.parse(map['creatAt']),
    );
  }
}
