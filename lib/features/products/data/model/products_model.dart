import 'package:stockscan/features/products/domain/entity/products.dart';

class ProductsModel extends Products {
  new({
    required super.id,
    required super.creatAt,
    required super.name,
    required super.categoryID,
    required super.barcode,
    required super.purechasePrice,
    required super.sellingPrice,
    required super.quantity,
    required super.productUnit,
    required super.picesPerCarton,
    required super.updateAT,
  });

  @override
  ProductsModel copyWith({
    String? id,
    String? categoryID,
    String? name,
    String? barcode,
    double? purechasePrice,
    double? sellingPrice,
    double? quantity,
    ProductUnit? productUnit,
    double? picesPerCarton,
    DateTime? creatAt,
    DateTime? updateAT,
  }) {
    return ProductsModel(
      id: id ?? this.id,
      categoryID: categoryID ?? this.categoryID,
      name: name ?? this.name,
      barcode: barcode ?? this.barcode,
      purechasePrice: purechasePrice ?? this.purechasePrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      quantity: quantity ?? this.quantity,
      picesPerCarton: picesPerCarton ?? this.picesPerCarton,
      productUnit: productUnit ?? this.productUnit,
      creatAt: creatAt ?? this.creatAt,
      updateAT: updateAT ?? this.updateAT,
    );
  }

  Map<String, dynamic> toMapSql() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'categoryID': categoryID,
      'barcode': barcode,
      'purechasePrice': purechasePrice,
      'sellingPrice': sellingPrice,
      'quantity': quantity,
      'productUnit': productUnit.name,
      'picesPerCarton': picesPerCarton,
      'creatAt': creatAt.toIso8601String(),
      'updateAT': updateAT.toIso8601String(),
    };
  }

  factory ProductsModel.fromMapSql(Map<String, dynamic> map) {
    return ProductsModel(
      id: map['id'] as String,
      name: map['name'] as String,
      categoryID: map['categoryID'] as String,
      barcode: map['barcode'] as String,
      purechasePrice: map['purechasePrice'] as double,
      sellingPrice: map['sellingPrice'] as double,
      quantity: map['quantity'] as double,
      productUnit: ProductUnit.values
          .where((element) => element.name == map['productUnit'])
          .first,
      picesPerCarton: map['picesPerCarton'] as double,
      creatAt: DateTime.parse(map['creatAt']),
      updateAT: DateTime.parse(map['updateAT']),
    );
  }
}
