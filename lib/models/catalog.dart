class CatalogModel{
  static final items = [
  Item(
    id: 1,
    name: "Lenevo Thinkpad",
    desc:
        "Thinkpad is a series of business-oriented laptop computers and tablets designed, developed, marketed, and sold by Lenovo.",
    price: 50000,
    image: "https://m.media-amazon.com/images/I/71BY+Xg9OuL._SX522_.jpg",
    color: "#33505a",
  ),
];
}

class Item {
  final String name;
  final String desc;
  final num price;
  final String image;
  final int id;
  final String color;

  const Item({
    required this.name,
    required this.desc,
    required this.price,
    required this.image,
    required this.id,
    required this.color,
  });
}


final product = [
  Item(
    id: 1,
    name: "Lenevo Thinkpad",
    desc:
        "Thinkpad is a series of business-oriented laptop computers and tablets designed, developed, marketed, and sold by Lenovo.",
    price: 50000,
    image: "https://m.media-amazon.com/images/I/71BY+Xg9OuL._SX522_.jpg",
    color: "#33505a",
  ),
];
