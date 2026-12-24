class SaleItem {
  final String id;
  final String saleID;
  final String productID;
  final String productName;
  final double quantity;
  final double unitPrice;
  final double subTotal;

  new({
    required this.id,
    required this.saleID,
    required this.productID,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.subTotal,
  });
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
}
