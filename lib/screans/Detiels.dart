import 'package:flutter/material.dart';
import 'package:flutter_application_samaholistic/models/shop.dart';

class Detiels extends StatelessWidget {
  final Shop shop;
  Detiels({super.key, required this.shop});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Proudec Detiels"), centerTitle: true),

      body: Center(
        child: Card(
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
              Text(shop.description),
              Text("${shop.price}"),
            ],
          ),
        ),
      ),
    );
  }
}
