import 'package:stockscan/features/sale_item/domain/entity/sale_item.dart';

class SaleItemModel extends SaleItem {
  new({
    required super.id,
    required super.saleID,
    required super.productID,
    required super.productName,
    required super.quantity,
    required super.unitPrice,
    required super.subTotal,
  });
  @override
  SaleItem copyWith({
    String? id,
    String? saleID,
    String? productID,
    String? productName,
    double? quantity,
    double? unitPrice,
    double? subTotal,
  }) {
    return SaleItem(
      id: id ?? this.id,
      saleID: saleID ?? this.saleID,
      productID: productID ?? this.productID,
      productName: productName ?? this.productName,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      subTotal: subTotal ?? this.subTotal,
    );
  }

  Map<String, dynamic> toMapSql() {
    return <String, dynamic>{
      'id': id,
      'saleID': saleID,
      'productID': productID,
      'productName': productName,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'subTotal': subTotal,
    };
  }

  factory SaleItemModel.fromMapSql(Map<String, dynamic> map) {
    return SaleItemModel(
      id: map['id'] as String,
      saleID: map['saleID'] as String,
      productID: map['productID'] as String,
      productName: map['productName'] as String,
      quantity: map['quantity'] as double,
      unitPrice: map['unitPrice'] as double,
      subTotal: map['subTotal'] as double,
    );
  }
}
