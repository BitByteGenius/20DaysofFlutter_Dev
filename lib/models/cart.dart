import 'package:flutter_application_21/core/store.dart';
import 'package:flutter_application_21/models/catalog.dart';
import 'package:velocity_x/velocity_x.dart';

class CartModel {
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
  num get totalPrice => item.fold(0, (total, current) => total + current.price);

}

class AddMutation extends VxMutation<MyStore> {
  final Item item;
  AddMutation(this.item);
  @override
  perform() {
    store!.cart._itemIds.add(item.id);
  }
}

class RemoveMutation extends VxMutation<MyStore> {
  final Item item;
  RemoveMutation(this.item);
  @override
  perform() {
    store!.cart._itemIds.remove(item.id);
  }
}
