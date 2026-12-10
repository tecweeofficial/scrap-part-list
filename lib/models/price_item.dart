class PriceItem {
  final String id;
  final String name;
  final String category;
  final double price;
  final String unit;
  final String? imageUrl;
  final String? specification;

  PriceItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
    this.imageUrl,
    this.specification,
  });

  factory PriceItem.fromMap(Map<String, dynamic> map) {
    return PriceItem(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      category: map['category']?.toString() ?? 'General',
      price: (map['price'] is num) ? (map['price'] as num).toDouble() : 0.0,
      unit: map['unit']?.toString() ?? 'kg',
      imageUrl: map['imageUrl']?.toString(),
      specification: map['specification']?.toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'unit': unit,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (specification != null) 'specification': specification,
    };
  }

  PriceItem copyWith({
    String? id,
    String? name,
    String? category,
    double? price,
    String? unit,
    String? imageUrl,
    String? specification,
  }) {
    return PriceItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      unit: unit ?? this.unit,
      imageUrl: imageUrl ?? this.imageUrl,
      specification: specification ?? this.specification,
    );
  }
}
