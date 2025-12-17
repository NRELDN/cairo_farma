import 'package:cairo_farma/components/colors.dart';
import 'package:flutter/material.dart';

class Txtformfield extends StatelessWidget {
  String? hintText;
  TextInputType? keyboardType;
  bool? obscureText;
  Txtformfield({super.key, this.hintText, this.keyboardType, this.obscureText});

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(
          horizontal: 20,
        ),
        decoration: BoxDecoration(
          color: AppColor.txtForm,
          borderRadius: BorderRadius.circular(10),
        ),
        child: TextFormField(
            keyboardType: keyboardType,
            obscureText: obscureText ?? false,
            decoration: InputDecoration(
              border: InputBorder.none,
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.deepPurple, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              hintText: hintText,
              hintStyle: const TextStyle(
                color: AppColor.txtFormHint,
                fontSize: 16,
                fontFamily: 'Poppins',
              ),
            )));
  }
}

class TxtformfieldWithHint extends StatelessWidget {
  String? hintText;
  TextInputType? keyboardType;
  bool? obscureText;
  Color? color;
  TextStyle? hintStyle;
  InputBorder? border;
  TxtformfieldWithHint(
      {super.key,
      this.hintText,
      this.keyboardType,
      this.obscureText,
      this.color,
      this.hintStyle,
      this.border});

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: TextFormField(
            keyboardType: keyboardType,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide(color: AppColor.eswd),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.deepPurple, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColor.eswd, width: 2),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              hintText: hintText,
              hintStyle: hintStyle,
            )));
  }
}

class TxtformfieldWithBorder extends StatelessWidget {
  String? hintText;
  TextInputType? keyboardType;
  bool? obscureText;
  Color? color;
  TextStyle? hintStyle;
  TxtformfieldWithBorder(
      {super.key,
      this.hintText,
      this.keyboardType,
      this.obscureText,
      this.color,
      this.hintStyle});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromARGB(255, 255, 255, 255),
      ),
      child: TextFormField(
        keyboardType: keyboardType,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          hintText: hintText,
          hintStyle: hintStyle,
        ),
      ),
    );
  }
}
