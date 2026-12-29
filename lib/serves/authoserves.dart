import 'package:dio/dio.dart';
import 'package:flutter_application_samaholistic/models/athou.dart';

class Authoserves {
  static Dio dio = Dio();

  static Future<Athou> login({
    required String password,
    required String email,
  }) async {
    try {
      Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
        data: {"email": email, "password": password},
      );
      return Athou.fromjosin(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }

  static Future<Athou> signup({
    required String password,
    required String email,
    required String name,
    required String phoneNumber,
  }) async {
    try {
      Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
        data: {
          "email": email,
          "password": password,
          "name": name,
          "phoneNumber": phoneNumber,
        },
      );
      return Athou.fromjosin(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }
}
