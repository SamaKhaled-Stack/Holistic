import 'package:flutter/material.dart';
import 'package:flutter_application_samaholistic/custom/shopapp.dart';
import 'package:flutter_application_samaholistic/provider/shopprovider.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Proudect"), centerTitle: true),

      body: Column(
        children: [
          Consumer<Shopprovider>(
            builder: (context, value, child) {
              final temp = value.shopModel?.shoplist;
              if (temp == null) {
                return Center(child: CircularProgressIndicator());
              }

              return Expanded(
                child: GridView.builder(
                  itemCount: temp.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemBuilder: (context, index) {
                    final task = temp[index];
                    return Shopapp(shop: task);
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
