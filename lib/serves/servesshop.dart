import 'package:dio/dio.dart';
import 'package:flutter_application_samaholistic/models/shop.dart';

class Servesshop {
  static Dio dio = Dio();

  static Future<ShopModel> get() async {
    try {
      final respose = await dio.get(
        "https://iats.runasp.net/api/Product/GetProducts",
      );
      return ShopModel.fromjosin(respose.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }
}
