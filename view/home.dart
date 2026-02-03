import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('قائمة التوصيل'))

        final List<String> images = ['img/1.png', 'img/2.png'];
        SizedBox(height: 220, child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: images.length, itemBuilder: (ctx,i)=>Image.asset(images[i])));
    Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        image: DecorationImage(image: AssetImage(images[i]), fit: BoxFit.cover),
      ),
    )
    final List<String> smallImages = ['img/s1.png','img/s2.png'];
    ListView.builder(scrollDirection: Axis.horizontal, itemCount: smallImages.length, itemBuilder: (ctx,i)=>Container(decoration: BoxDecoration(image: DecorationImage(image: AssetImage(smallImages[i]))))));

    );
    Expanded(
    child: ListView.builder(
    itemCount: 8,
    itemBuilder: (ctx,index) => Container(
    child: ListTile(
    leading: Image.asset(smallImages[index]),
    title: Text('طلب رقم $index'),
    ),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black12)]),
    ),
    ),
    );
    Directionality(textDirection: TextDirection.rtl, child: Scaffold(...));

  }
}
