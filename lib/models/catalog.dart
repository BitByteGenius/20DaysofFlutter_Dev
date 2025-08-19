// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CatalogModel {
   // Singleton instance
  static final CatModel  = CatalogModel._internal();

  // Private constructor
  CatalogModel._internal();

  // Factory constructor returns the same instance
  factory CatalogModel() => CatModel;

  static List<Item> items = [];

  //Get item get by ID

   Item? getById(int id) {
    try {
      return items.firstWhere((element) => element.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get item by position
   Item getByPosition(int pos) => items[pos];
}

class Item {
  final String name;
  final String desc;
  final num price;
  final String image;
  final int id;
  final String color;

  Item({
    required this.name,
    required this.desc,
    required this.price,
    required this.image,
    required this.id,
    required this.color,
  });

  Item copyWith({
    String? name,
    String? desc,
    num? price,
    String? image,
    int? id,
    String? color,
  }) {
    return Item(
      name: name ?? this.name,
      desc: desc ?? this.desc,
      price: price ?? this.price,
      image: image ?? this.image,
      id: id ?? this.id,
      color: color ?? this.color,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'desc': desc,
      'price': price,
      'image': image,
      'id': id,
      'color': color,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      name: map['name'] as String,
      desc: map['desc'] as String,
      price: map['price'] as num,
      image: map['image'] as String,
      id: map['id'] as int,
      color: map['color'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Item.fromJson(String source) =>
      Item.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Item(name: $name, desc: $desc, price: $price, image: $image, id: $id, color: $color)';
  }

  @override
  bool operator ==(covariant Item other) {
    if (identical(this, other)) return true;

    return other.name == name &&
        other.desc == desc &&
        other.price == price &&
        other.image == image &&
        other.id == id &&
        other.color == color;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        desc.hashCode ^
        price.hashCode ^
        image.hashCode ^
        id.hashCode ^
        color.hashCode;
  }
}
