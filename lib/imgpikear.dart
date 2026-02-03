// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// // import 'main.dart';

// class Imgpikear extends StatefulWidget {
//   const Imgpikear({super.key});

//   @override
//   State<Imgpikear> createState() => _ImgpikearState();
// }

// class _ImgpikearState extends State<Imgpikear> {
//   File? image;

//   final imagepicker = ImagePicker();

//   uploadImage() async {
//     var pickedImage = await imagepicker.pickImage(source: ImageSource.gallery);
//     if (pickedImage != null) {
//       setState(() {
//         image = File(pickedImage.path);
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("IMAGPIKER")),
//       body: Column(
//         children: [
//           Container(
//             child: IconButton(
//               icon: Icon(Icons.image),
//               onPressed: uploadImage,
//               color: Color(0xFF800020),
//             ),
//           ),
//           image == null ? Text("not image") : Image.file(image!),
//         ],
//       ),
//     );
//   }
// }
