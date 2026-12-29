import 'package:flutter/material.dart';

class Textfield extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final Icon prefix;
  final Widget? sufiex;
  final bool ob;

  Textfield({
    super.key,
    required this.controller,
    required this.label,
    required this.prefix,
    this.sufiex,
    this.ob = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: ob,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Pleses Enter data";
        } else if (label == "UserName" && value.length < 3) {
          return "Plesse enter most charter";
        } else if (label == "Password" && value.length < 8) {
          return "Plesse enter most  3 charter";
        } else if (label == "Phone" && value.length != 11) {
          return "Plesse enter 11 charter";
        } else if (label == "Email" && !value.contains("@gmail.com")) {
          return "Plesse enter  @gmail.com";
        }
      },
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),

        labelText: label,
        prefixIcon: prefix,
        suffixIcon: sufiex,
      ),
    );
  }
}
