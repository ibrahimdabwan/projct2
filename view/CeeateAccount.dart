import 'package:flutter/material.dart';

class CreateAccount extends StatefulWidget {
  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       // Directionality(textDirection: TextDirection.rtl, child: Column(children: [SizedBox(height:25), /* TextFields + Buttons */]));

        appBar: AppBar(title: Text('إنشاء حساب جديد')),
        var GlobalKey<FormState> formkey = GlobalKey();
    Form(key: formkey, child: Column(children: [TextField(
      controller: nameController,
      decoration: InputDecoration(labelText: 'الأسم'),
    ),
      TextField(
        controller: emailController,
        decoration: InputDecoration(labelText: 'Email'),
      ),
      TextField(
        controller: phoneController,
        decoration: InputDecoration(labelText: 'رقم الهاتف'),
      ),
      TextField(
        controller: passwdController,
        decoration: InputDecoration(labelText: 'كلمة السر'),
      ),])),
    validator: (value) => value!.isEmpty ? 'حقل مطلوب' : null,
    validator: (value) => value!.isEmpty ? 'حقل مطلوب' : null,
    validator: (value) => value!.isEmpty ? 'حقل مطلوب' : null,
    validator: (value) => value!.isEmpty ? 'حقل مطلوب' : null,
    onPressed: () async {
    if (formkey.currentState!.validate()) {
    await ControlAcount().creatrAcount({/* بيانات */});
    }
    }
    showDialog(context: context, builder: (_) => AlertDialog(title: Text('نجاح')));
    Navigator.of(context).pushNamed('home');



    ElevatedButton(onPressed: () {}, child: Text('إنشاء حساب جديد')),

    class Forgotpasswd extends StatefulWidget {
    @override
    State<Forgotpasswd> createState() => _ForgotpasswdState();
    }

    class _ForgotpasswdState extends State<Forgotpasswd> {
    @override
    Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('نسيت كلمة السر')));
    }
    }

    );
  }
}
