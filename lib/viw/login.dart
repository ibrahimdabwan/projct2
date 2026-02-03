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
      TextField(
        controller: phoneController,
        decoration: InputDecoration(labelText: 'رقم الهاتف أو الايميل'),
        keyboardType: TextInputType.emailAddress,
      ),
      TextField(
        controller: passwdController,
        decoration: InputDecoration(labelText: 'كلمة السر'),
        obscureText: true,
      ),
      ElevatedButton(
        onPressed: () {},
        child: Text('دخول'),
      )
        onPressed: () async {
      Map respons = await _acount.login({
        'phone': phoneController.text.trim(),
        'password': passwdController.text.trim(),
      });
    }
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(respons['title']),
        content: Text(respons['content']),
      ),
    );
    if (respons['val'] != 0) {
      Navigator.of(context).pushNamedAndRemoveUntil('home', (_) => false);
    }
    GestureDetector(
      onTap: () => Navigator.of(context).pushNamed('fpas'),
      child: Text('نسيت كلمة السر؟'),
    )
    GestureDetector(
      onTap: () => Navigator.of(context).pushNamed('creatAc'),
      child: Text('إنشاء حساب جديد'),
    )
    GestureDetector(
      onTap: () => Navigator.of(context).pushNamed('home'),
      child: Text('الدخول كضيف'),
    )
    Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [/* جميع Widgets السابقة */],
      ),
    )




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
