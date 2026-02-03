import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyTextFromeFilde extends StatefulWidget {
  TextEditingController mycontroller = TextEditingController();
  Color myColor;
  bool pasV = true;
  // Function? onChanged;
  String? lable;
  IconData? iconSuffix;
  IconData? iconPrefix;
  TextInputType? keyboardType;
  int? min, max;
  String on;
  MyTextFromeFilde({
    required this.mycontroller,
    // this.onChanged,
    this.on = "a",
    this.myColor = const Color(0xFF800020),
    this.lable,
    this.iconPrefix,
    this.iconSuffix,
    this.keyboardType,
    this.max,
    this.min,
    super.key,
  });

  @override
  State<MyTextFromeFilde> createState() => _MyTextFromeFildeState();
}

class _MyTextFromeFildeState extends State<MyTextFromeFilde> {
  late String textvalid;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: widget.max,
      minLines: widget.min,
      obscureText: !widget.pasV,
      cursorColor: widget.myColor,
      controller: widget.mycontroller,
      keyboardType: widget.keyboardType,

      decoration: InputDecoration(
        labelText: widget.lable,

        labelStyle: TextStyle(color: widget.myColor),

        prefixIcon: ficonPrefix(),
        suffixIcon: ficonsuffix(),

        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: widget.myColor, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: widget.myColor, width: 3),
        ),
      ),

      validator: (value) {
        if (value!.trim().isEmpty) {
          return 'رجاء ادخل ${widget.lable}';
        }
        return null;
      },
      onSaved: (value) {
        textvalid = value!;
      },
    );
  }

  Icon ficonPrefix() {
    return Icon(
      //  Icons.abc,
      // ignore: unrelated_type_equality_checks
      widget.iconPrefix == Null ? Icons.abc : widget.iconPrefix,
      color: widget.myColor,
    );
  }

  IconButton ficonsuffix() {
    return IconButton(
      //  Icons.abc,
      // ignore: unrelated_type_equality_checks
      icon: Icon(widget.iconSuffix == Null ? Icons.abc : widget.iconSuffix),
      // ,
      color: widget.myColor,
      onPressed: () {
        setState(() {
          if (widget.iconSuffix == Icons.visibility) {
            widget.pasV = !widget.pasV;
            widget.iconSuffix = Icons.visibility_off;
          } else if (widget.iconSuffix == Icons.visibility_off) {
            widget.pasV = !widget.pasV;
            widget.iconSuffix = Icons.visibility;
          }
        });
      },
    );
  }
}
