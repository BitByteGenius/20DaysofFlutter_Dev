import 'package:flutter_application_21/models/catalog.dart';

class CartModel {

   // Singleton instance
  static final CartModel _cartModel = CartModel._internal();

  // Private constructor
  CartModel._internal();

  // Factory constructor returns the same instance
  factory CartModel() => _cartModel;


  //catalog field
  late CatalogModel _catalog;

  //Collection of ids- store ids of each item
  final List<int> _itemIds = [];

  // Example usage of _catalog to avoid unused field warning
  CatalogModel get catalog => _catalog;

  set catalog(CatalogModel newCatalog) {
    _catalog = newCatalog;
  }

  //Get item in the cart
  List<Item> get item =>
      _itemIds.map((id) => _catalog.getById(id)).whereType<Item>().toList();

  //Get total price
  num get totalPrice =>
      item.fold(0, (total, current) => total + current.price);

  //add item

  void add(Item item) {
    _itemIds.add(item.id);
  }

  //Remove Item

  void remove(Item item) {
    _itemIds.remove(item.id);
  }
}
