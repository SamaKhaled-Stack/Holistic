import 'package:flutter/material.dart';
import 'package:flutter_application_samaholistic/models/athou.dart';
import 'package:flutter_application_samaholistic/serves/authoserves.dart';

class Athoprovider extends ChangeNotifier {
  Athou? athou;

  Future<bool> login({required String password, required String email}) async {
    final response = await Authoserves.login(password: password, email: email);

    athou = response;

    return response.statusCode;
  }

  Future<bool> signup({
    required String password,
    required String email,
    required String name,
    required String phoneNumber,
  }) async {
    final response = await Authoserves.signup(
      password: password,
      email: email,
      name: name,
      phoneNumber: phoneNumber,
    );
    athou = response;

    return response.statusCode;
  }
}
