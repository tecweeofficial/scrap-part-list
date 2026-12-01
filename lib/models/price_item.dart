class PriceItem {
  final String id;
  final String name;
  final String category;
  final double price;
  final String unit;

  PriceItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
  });

  factory PriceItem.fromMap(Map<String, dynamic> map) {
    return PriceItem(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      category: map['category']?.toString() ?? 'General',
      price: (map['price'] is num) ? (map['price'] as num).toDouble() : 0.0,
      unit: map['unit']?.toString() ?? 'kg',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'unit': unit,
    };
  }

  PriceItem copyWith({
    String? id,
    String? name,
    String? category,
    double? price,
    String? unit,
  }) {
    return PriceItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      unit: unit ?? this.unit,
    );
  }
}
