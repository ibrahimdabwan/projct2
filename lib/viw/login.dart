import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تسجيل الدخول')),
      body: Center(child: Text('Login Page')),

      SizedBox(
        height: 200,
        child: PageView(
          children: [
            Image.asset("img/1.png"),
            Image.asset("img/2.png"),
            Image.asset("img/3.png"),
            Image.asset("img/4.png"),
          ],
        ),
      ),
    );
  }
}
