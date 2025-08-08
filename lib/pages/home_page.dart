import 'package:flutter/material.dart';
import 'package:flutter_application_21/models/catalog.dart';
import 'package:flutter_application_21/utils/widgets/drawer.dart';
import 'package:flutter_application_21/utils/widgets/item_widget.dart';

// Day5 we leart about context and costraints.

class HomePage extends StatelessWidget {
  final int days = 30;
  final String name = "Codepur";

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final dummyList = List.generate(50, (index) => CatalogModel.items[0]);
    return Scaffold(
      appBar: AppBar(title: Text("Catalog app")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: dummyList.length,
          itemBuilder: (context, index) {
            return ItemWidget(item: dummyList[index],
            );
          },
        ),
      ),
      drawer: MyDrawer(),
    );
  }
}
