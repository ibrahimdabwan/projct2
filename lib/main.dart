import 'package:flutter/material.dart';
import 'package:projct1/view/creat_account.dart';
import 'package:projct1/view/forgotpasswd.dart';
import 'package:projct1/view/home.dart';

// import 'imgpikear.dart';
import 'view/login.dart';

void main() {
  runApp((MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //  home: Login(),
      initialRoute: "login",
      routes: {
        "login": (context) => Login(),
        "home": (context) => Home(),

        "fpas": (context) => Forgotpasswd(),
        "creatAc": (context) => CreateAccount(),
      },
    );
  }
}
