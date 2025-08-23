import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_application_21/core/store.dart';
import 'package:flutter_application_21/models/cart.dart';
import 'package:flutter_application_21/utils/routes.dart';
import 'package:flutter_application_21/utils/widgets/home_widgets/catalog_header.dart';
import 'package:flutter_application_21/utils/widgets/home_widgets/catalog_list.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter_application_21/models/catalog.dart';
import 'package:flutter_application_21/utils/widgets/themes.dart';
import 'package:http/http.dart' as http;

// Day5 we learnt about context and constraints.

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final int days = 30;
  final String name = "Codepur";
  final url = "https://raw.githubusercontent.com/BitByteGenius/20DaysofFlutter_Dev/refs/heads/day16/assets/files/catalog.json";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    await Future.delayed(const Duration(seconds: 2));
    //final catalogjson = await rootBundle.loadString(
    //  "assets/files/catalog.json",
    //);
    final response = await http.get(Uri.parse(url));
    final catalogJson = response.body;
    final decodeData = jsonDecode(catalogJson);
    var productsData = decodeData["products"];

    CatalogModel.items = List.from(
      productsData,
    ).map<Item>((item) => Item.fromMap(item)).toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final cart = (VxState.store as MyStore).cart;
    return Scaffold(
      backgroundColor: context.canvasColor,
      floatingActionButton: VxBuilder(
        mutations: {AddMutation, RemoveMutation},
        builder: (context, store, status) =>
            FloatingActionButton(
              onPressed: () => Navigator.pushNamed(context, MyRoutes.cartRoute),
              backgroundColor: MyTheme.darkBluishColor,
              child: Icon(CupertinoIcons.cart, color: Colors.white),
            ).badge(
              color: Vx.red500,
              size: 20,
              count: cart.item.length,
              textStyle: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
      ),
      body: SafeArea(
        child: Container(
          padding: Vx.m32,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CatalogHeader(),
              if (CatalogModel.items.isNotEmpty)
                CatalogList().py16().expand()
              else
                CircularProgressIndicator().centered().py16().expand(),
            ],
          ),
        ),
      ),
    );
  }
}
