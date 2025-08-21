import 'package:flutter/material.dart';
import 'package:flutter_application_21/core/store.dart';
import 'package:flutter_application_21/models/cart.dart';
import 'package:flutter_application_21/utils/widgets/themes.dart';
import 'package:velocity_x/velocity_x.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.creamColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: "Cart".text.make(),
      ),
      body: Column(
        children: [_CartList().p32().expand(), Divider(), _CartTotal()],
      ),
    );
  }
}

class _CartTotal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: 200,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          VxConsumer<MyStore>(
             mutations: {RemoveMutation},
             builder: (context, store, status) {
             final CartModel cart = (VxState.store as MyStore).cart;
             return "\$${cart.totalPrice}"
             .text
             .xl5
             .color(context.theme.cardColor)
             .make();
              },
              ),
                30.widthBox,
                ElevatedButton(
               onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: "Buying not supported yet".text.make()),
              );
            },
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(context.theme.cardColor),
            ),
            child: "Buy".text.white.make(),
          ).w32(context),
        ],
      ),
    );
  }
}

class _CartList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return VxBuilder(
      mutations: {RemoveMutation},
      builder: (context, _, __) {
        final CartModel cart = (VxState.store as MyStore).cart;
        return (cart.item.isEmpty)
            ? "Nothing to show".text.xl3.make()
            : ListView.builder(
                itemCount: cart.item.length,
                itemBuilder: (context, index) => ListTile(
                  leading: Icon(Icons.done),
                  trailing: IconButton(
                    icon: Icon(Icons.remove_circle_outline),
                    onPressed: () => RemoveMutation(cart.item[index]),
                  ),
                  title: cart.item[index].name.text.make(),
                ),
              );
      },
    );
  }
}
