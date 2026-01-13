import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// ignore: must_be_immutable
class AcceptWidget extends StatelessWidget {


  AcceptWidget({
    this.size = 35,
    this.gradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF75CBBF),
        Color(0xFF075E54),
      ]),
    @required this.onTap
  });


  final double size;
  final LinearGradient gradient;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: gradient
        ),
        child: FittedBox(child: Icon(CupertinoIcons.checkmark_alt,color: Colors.white,)),
      ),
    );
  }
}