import 'package:flutter/material.dart';
import 'package:flutter_application_samaholistic/models/shop.dart';
import 'package:flutter_application_samaholistic/serves/servesshop.dart';

class Shopprovider extends ChangeNotifier {
  ShopModel? shopModel;

  Future<void> get() async {
    final response = await Servesshop.get();
    shopModel = response;
    notifyListeners();
  }
}
