import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('قائمة التوصيل'))

        final List<String> images = ['img/1.png', 'img/2.png'];
        SizedBox(height: 220, child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: images.length, itemBuilder: (ctx,i)=>Image.asset(images[i])));
    );
  }
}
