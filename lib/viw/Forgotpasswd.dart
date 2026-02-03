import 'package:flutter/material.dart';

class Forgotpasswd extends StatefulWidget {
  @override
  State<Forgotpasswd> createState() => _ForgotpasswdState();
}

class _ForgotpasswdState extends State<Forgotpasswd> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('نسيت كلمة السر'),
        TextField(
          controller: phoneController,
          decoration: InputDecoration(labelText: 'رقم الهاتف/البريد'),
        ),
        TextField(
          controller: passwdController,
          decoration: InputDecoration(labelText: 'كلمة السر الجديدة'),
        ),
      ),
    );
  }
}
