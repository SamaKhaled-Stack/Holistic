class Shop {
  final int id;
  final String name;
  final String imageUrl;
  final String description;
  final num price;

  Shop({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.description,
    required this.price,
  });
}

class ShopModel {
  final List<Shop> shoplist;

  ShopModel({required this.shoplist});

  factory ShopModel.fromjosin(Map<String, dynamic> josin) {
    final templist = josin["response"]
        .map<Shop>(
          (item) => Shop(
            id: item["id"] ?? 0,
            name: item["name"] ?? "",
            imageUrl: item["imageUrl"] ?? "",
            description: item["description"] ?? "",
            price: item["price"] ?? 0,
          ),
        )
        .toList();
    return ShopModel(shoplist: templist);
  }
}
