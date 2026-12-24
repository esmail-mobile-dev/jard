import 'package:stockscan/features/sales/domain/entity/sale.dart';

class SaleModel extends Sale {
  new({required super.id, required super.totalAmount, required super.updateAT});
  @override
  Sale copyWith({String? id, double? totalAmount, DateTime? updateAT}) {
    return Sale(
      id: id ?? this.id,
      totalAmount: totalAmount ?? this.totalAmount,
      updateAT: updateAT ?? this.updateAT,
    );
  }

  Map<String, dynamic> toMapSql() {
    return <String, dynamic>{
      'id': id,
      'totalAmount': totalAmount,
      'updateAT': updateAT.toIso8601String(),
    };
  }

  factory SaleModel.fromMapSql(Map<String, dynamic> map) {
    return SaleModel(
      id: map['id'] as String,
      totalAmount: map['totalAmount'] as double,
      updateAT: DateTime.parse(map['updateAT']),
    );
  }
}
