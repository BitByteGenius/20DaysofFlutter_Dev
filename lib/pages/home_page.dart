import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:flutter_application_21/models/catalog.dart';
import 'package:flutter_application_21/utils/widgets/drawer.dart';
import 'package:flutter_application_21/utils/widgets/item_widget.dart';

// Day5 we leart about context and costraints.

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final int days = 30;

  final String name = "Codepur";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  loadData() async {
  await Future.delayed(Duration(seconds: 2));
  final catalogjson = await rootBundle.loadString(
    "assets/files/catalog.json",
  );
  final decodeData = jsonDecode(catalogjson);
  var productsData = decodeData["products"]; // fixed key

  CatalogModel.items = List.from(productsData)
      .map<Item>((item) => Item.fromMap(item))
      .toList();

  setState(() {});
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Catalog app")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: (CatalogModel.items != null && CatalogModel.items.isNotEmpty)
    ? ListView.builder(
        itemCount: CatalogModel.items.length,
        itemBuilder: (context, index) => ItemWidget(
            item: CatalogModel.items[index],
       ),
      )
    : Center(
        child: CircularProgressIndicator(),
      ),

      ),
      drawer: MyDrawer(),
    );
  }
}
