import 'package:flutter/material.dart';

class Forgotpasswd extends StatefulWidget {
  @override
  State<Forgotpasswd> createState() => _ForgotpasswdState();
}

class _ForgotpasswdState extends State<Forgotpasswd> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        Directionality(textDirection: TextDirection.rtl, child: Form(...));
      appBar: AppBar(title: Text('نسيت كلمة السر')),
      Form(key: formkey, child: Column(children: []));
      TextField(
        controller: phoneController,
        decoration: InputDecoration(labelText: 'رقم الهاتف/البريد'),
      ),
      TextField(
        controller: passwdController,
        decoration: InputDecoration(labelText: 'كلمة السر الجديدة'),
      ),
        ElevatedButton(
          onPressed: () async {
            await ControlAcount().fPassword({'phone': phoneController.text, 'password': passwdController.text});
          },
          child: Text('تعديل'),
        ),

        ElevatedButton(
        onPressed: () async {
          await ControlAcount().fPassword({
            'phone': phoneController.text,
            'password': passwdController.text,
          });
        },
        child: Text('تعديل'),
      ),
        showDialog(context: context, builder: (_) => AlertDialog(title: Text('تم التعديل')));

    );
  }
}
