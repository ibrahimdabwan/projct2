import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyButton extends StatelessWidget {
  Function onPress;
  String text;
  Color mycolor;
  double width;

  //Function(GlobalKey v,) onPress;
  MyButton({
    //   required this.onPress(va),
    required this.onPress(),
    required this.text,
    this.mycolor = const Color(0xFF800020),
    this.width = double.infinity,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        onPressed: () {
          onPress();
        },
        // () {
        // Navigator.of(context).pushReplacementNamed('home');
        //   if (formkye.currentState!.validate()) {
        //     formkye.currentState!.save();
        //     // print('الرجاء ادخال ');
        //   } else {
        //     //   Navigator.of(context).pushNamed('home');
        //   }
        // },
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 14),
          backgroundColor: mycolor,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
