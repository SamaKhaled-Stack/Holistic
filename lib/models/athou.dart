class Athou {
  final String message;
  final bool statusCode;

  Athou({required this.message, required this.statusCode});

  factory Athou.fromjosin(Map<String, dynamic> josin) {
    return Athou(message: josin["message"], statusCode: josin["statusCode"]);
  }
}
