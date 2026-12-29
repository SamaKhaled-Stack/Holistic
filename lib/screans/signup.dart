import 'package:flutter/material.dart';
import 'package:flutter_application_samaholistic/custom/textfield.dart';
import 'package:flutter_application_samaholistic/provider/athoprovider.dart';
import 'package:flutter_application_samaholistic/screans/login.dart';
import 'package:provider/provider.dart';

class Signup extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  GlobalKey<FormState> kyy = GlobalKey<FormState>();

  Signup({super.key});

  @override
  Widget build(BuildContext context) {
    final Objectprovider = context.read<Athoprovider>();
    return Scaffold(
      appBar: AppBar(title: Text("SignUp"), centerTitle: true),

      body: Form(
        key: kyy,
        child: Column(
          children: [
            SizedBox(height: 20),
            Textfield(
              controller: nameController,
              label: "UserName",
              prefix: Icon(Icons.person),
            ),
            SizedBox(height: 20),
            Textfield(
              controller: phoneController,
              label: "Phone",
              prefix: Icon(Icons.phone),
            ),
            SizedBox(height: 20),
            Textfield(
              controller: emailController,
              label: "Email",
              prefix: Icon(Icons.email),
            ),
            SizedBox(height: 20),
            Textfield(
              controller: passwordController,
              label: "Password",
              prefix: Icon(Icons.lock),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (kyy.currentState!.validate()) {
                  final susec = await Objectprovider.signup(
                    password: passwordController.text,
                    email: emailController.text,
                    name: nameController.text,
                    phoneNumber: phoneController.text,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(Objectprovider.athou!.message)),
                  );

                  if (susec) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  }
                }
              },
              child: Text("SignUp"),
            ),
            SizedBox(height: 20),

            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Alredy Have acount?"),
                SizedBox(height: 20),

                TextButton(
                  onPressed: () async {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },
                  child: Text("Login"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
