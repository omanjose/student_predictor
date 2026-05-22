import 'package:flutter/material.dart';

class CustomBtn extends StatelessWidget {
  final String text;
  final Color color,bkgColor;
  final VoidCallback onTap;
  const CustomBtn({super.key, required this.text, required this.color, required this.onTap, required this.bkgColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: bkgColor,
          borderRadius: BorderRadius.circular(15),
        ),
        width: 200,
        height: 45,
        child: Center(
          child: Text(text,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: color
          ),),
        ),
      ),
    );
  }
}
