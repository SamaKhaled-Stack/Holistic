import 'package:flutter/material.dart';
import 'package:flutter_application_samaholistic/models/shop.dart';
import 'package:flutter_application_samaholistic/screans/Detiels.dart';

class Shopapp extends StatelessWidget {
  final Shop shop;
  Shopapp({super.key, required this.shop});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Detiels(shop: shop)),
        );
      },
      child: Column(
        children: [
          Image.network(
            shop.imageUrl,
            height: 100,
            errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.broken_image);
            },
          ),

          Text(shop.name),
          Text("${shop.price}"),
        ],
      ),
    );
  }
}
