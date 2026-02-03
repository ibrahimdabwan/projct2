import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyGestureDetector extends StatelessWidget {
  String text;
  Color color;
  Function onTap;
  MyGestureDetector({
    required this.text,
    required this.onTap,
    this.color = const Color(0xFF800020),
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18,
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
      onTap: () => onTap(),
    );
  }
}
