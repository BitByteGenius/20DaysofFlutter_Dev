import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_21/utils/widgets/themes.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter_application_21/models/catalog.dart';
import 'package:flutter_application_21/models/cart.dart';


class AddToCart extends StatelessWidget {
  final Item catalog;
  AddToCart({super.key, required this.catalog});


  final _cart = CartModel();
  @override
  Widget build(BuildContext context) {
    bool isInCart = _cart.item.contains(catalog) ?? false;
    return ElevatedButton(
      onPressed: () {
        if (!isInCart) {
          isInCart = isInCart.toggle();
          final _catalog = CatalogModel();
          //final cart = CartModel();
          _cart.catalog = _catalog;
          _cart.add(catalog);
        }
      },
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(MyTheme.creamColor),
        shape: WidgetStateProperty.all(StadiumBorder()),
      ),
      child: isInCart ? Icon(Icons.done) : Icon(CupertinoIcons.cart_badge_plus),
    );
  }
}