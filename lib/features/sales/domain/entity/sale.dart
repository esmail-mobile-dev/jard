class Sale {
  final String id;
  final double totalAmount;
  final DateTime updateAT;

  new({required this.id, required this.totalAmount, required this.updateAT});

  Sale copyWith({String? id, double? totalAmount, DateTime? updateAT}) {
    return Sale(
      id: id ?? this.id,
      totalAmount: totalAmount ?? this.totalAmount,
      updateAT: updateAT ?? this.updateAT,
    );
  }
}
