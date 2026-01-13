import 'package:flutter/material.dart';
// ignore: must_be_immutable
class RightArrowWidget extends StatelessWidget {


  RightArrowWidget({
    this.gradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF75CBBF),
        Color(0xFF075E54),
      ]),
    this.size = 35,
    this.onTap,
  });


  final LinearGradient gradient;
  final double size;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(3),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: gradient
        ),
        child: FittedBox(child: Icon(Icons.arrow_forward_rounded,color: Colors.white,)),
      ),
    );
  }
}