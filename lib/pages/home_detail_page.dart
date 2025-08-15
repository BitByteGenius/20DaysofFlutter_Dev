import 'package:flutter/material.dart';
import 'package:flutter_application_21/models/catalog.dart';
import 'package:flutter_application_21/utils/widgets/themes.dart';
import 'package:velocity_x/velocity_x.dart';

class HomeDetailPage extends StatelessWidget {
  final Item catalog;

 const HomeDetailPage({
  Key? key,
  required this.catalog,
}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: MyTheme.creamColor,
      bottomNavigationBar: Container(
        color: Colors.white,
        child: ButtonBar(
                alignment: MainAxisAlignment.spaceBetween,
                buttonPadding: EdgeInsets.zero,
                children: [
                  
                  "\$${catalog.price}".text.bold.xl3.make(),
                  ElevatedButton(onPressed: (){},
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(MyTheme.creamColor),
        
                    shape: WidgetStateProperty.all(
                      StadiumBorder(),
                    )
                  ),
                   child: "Buy".text.make(),
                   ).wh(100, 35),
                ],
              ).py32(),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Hero(
              tag: Key(catalog.id.toString()),
              child: Image.network(catalog.image),
            ).h32(context),
            Expanded(
              child: VxArc(
               height: 30.0,
               arcType: VxArcType.convey,
               edge: VxEdge.top,
              child: Container(
                color: Colors.white,
                child: Column(
                  children: [
                    catalog.name.text.xl4.bold.make(),
                    catalog.desc.text.textStyle(context.captionStyle).xl.make(),
                    10.heightBox,
                  ],
                ).py64(),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
