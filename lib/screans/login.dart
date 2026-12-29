import 'package:flutter/material.dart';
import 'package:flutter_application_samaholistic/custom/textfield.dart';
import 'package:flutter_application_samaholistic/provider/athoprovider.dart';
import 'package:flutter_application_samaholistic/screans/homepage.dart';

import 'package:flutter_application_samaholistic/screans/signup.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> kyy = GlobalKey<FormState>();

  Login({super.key});

  @override
  Widget build(BuildContext context) {
    final Objectprovider = context.read<Athoprovider>();
    return Scaffold(
      appBar: AppBar(title: Text("SignUp"), centerTitle: true),

      body: Form(
        key: kyy,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(Icons.person, size: 50),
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
                  final susec = await Objectprovider.login(
                    password: passwordController.text,
                    email: emailController.text,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(Objectprovider.athou!.message)),
                  );

                  if (susec) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Homepage()),
                    );
                  }
                }
              },
              child: Text("Login"),
            ),
            SizedBox(height: 20),

            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(" dont Have any acount?"),
                SizedBox(height: 20),

                TextButton(
                  onPressed: () async {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Signup()),
                    );
                  },
                  child: Text("Signup"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
