class Product {
  const Product({
    this.id,
    required this.name,
    required this.quantity,
  });

  final int? id;
  final String name;
  final int quantity;

  Product copyWith({int? id, String? name, int? quantity}) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
    );
  }

  Map<String, Object?> toMap() {
    return <String, Object?>{
      'id': id,
      'name': name,
      'quantity': quantity,
    };
  }

  factory Product.fromMap(Map<String, Object?> map) {
    return Product(
      id: map['id'] as int?,
      name: map['name'] as String? ?? '',
      quantity: map['quantity'] as int? ?? 0,
    );
  }
}
