import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_21/core/store.dart';
import 'package:flutter_application_21/utils/widgets/themes.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter_application_21/models/catalog.dart';
import 'package:flutter_application_21/models/cart.dart';

class AddToCart extends StatelessWidget {
  final Item catalog;
  const AddToCart({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return VxBuilder(
      mutations: {AddMutation, RemoveMutation},
      builder: (context, _, __) {
        final CartModel cart = (VxState.store as MyStore).cart;
        bool isInCart = cart.item.contains(catalog) ?? false;

        return ElevatedButton(
          onPressed: () {
            if (!isInCart) {
              AddMutation(catalog);
            }
          },
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(MyTheme.creamColor),
            shape: MaterialStateProperty.all(const StadiumBorder()),
          ),
          child: isInCart
              ? const Icon(Icons.done)
              : const Icon(CupertinoIcons.cart_badge_plus),
        );
      },
    );
  }
}
