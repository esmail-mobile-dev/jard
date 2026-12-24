enum ProductUnit { unit, carton }

class Products {
  final String id;
  final String categoryID;
  final String name;
  final String barcode;
  final double purechasePrice;
  final double sellingPrice;
  final double quantity;
  final ProductUnit productUnit;
  final double picesPerCarton;
  final DateTime creatAt;
  final DateTime updateAT;

  new({
    required this.id,
    required this.categoryID,
    required this.name,
    required this.barcode,
    required this.purechasePrice,
    required this.sellingPrice,
    required this.quantity,
    required this.productUnit,
    required this.picesPerCarton,
    required this.creatAt,
    required this.updateAT,
  });
  Products copyWith({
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
    return Products(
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
}
