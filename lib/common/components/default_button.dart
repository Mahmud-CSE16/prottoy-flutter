import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// ignore: must_be_immutable
class DefaultButton extends StatelessWidget {
  Function onPressed;
  String buttonText;
  String rightIconPath;
  String leftIconPath;
  LinearGradient linearGradient;
  DefaultButton({@required this.onPressed, this.leftIconPath, this.rightIconPath,@required this.buttonText,this.linearGradient=const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors:  [
        Color(0xFF75CBBF),
        Color(0xFF075E54),
      ])});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        alignment: Alignment.center,
        constraints: BoxConstraints(minWidth: 80),
        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 6),
        decoration: BoxDecoration(
          gradient: linearGradient,
          borderRadius: BorderRadius.circular(7),
        ),
        child: FittedBox(child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if(leftIconPath!=null) Padding(
              padding: const EdgeInsets.only(top:2.0,left: 10),
              child: SvgPicture.asset(leftIconPath,height: 17,),
            ),
            Text(buttonText,style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w500),textAlign: TextAlign.center,),
            if(rightIconPath!=null) Padding(
              padding: const EdgeInsets.only(top:2.0,left: 10),
              child: SvgPicture.asset(rightIconPath,height: 17,),
            ),
          ],
        )),
      ),
    );
  }
}



// ignore: must_be_immutable
class DefaultCircleButton extends StatelessWidget {
  Function onPressed;
  String buttonText;
  String leftIconPath;
  String rightIconPath;
  LinearGradient linearGradient;
  DefaultCircleButton({@required this.onPressed, this.rightIconPath, this.leftIconPath ,@required this.buttonText,this.linearGradient=const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors:  [
        Color(0xFF75CBBF),
        Color(0xFF075E54),
      ])});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        alignment: Alignment.center,
        constraints: BoxConstraints(minWidth: 80),
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 6),
        decoration: BoxDecoration(
          gradient: linearGradient,
          borderRadius: BorderRadius.circular(20),
        ),
        child: FittedBox(child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if(leftIconPath!=null) Padding(
              padding: const EdgeInsets.only(top:2.0,left: 10),
              child: SvgPicture.asset(leftIconPath,height: 17,),
            ),
            Text(buttonText,style: TextStyle(color: Colors.white,fontSize: 15,fontWeight: FontWeight.w500),textAlign: TextAlign.center,),
            if(rightIconPath!=null) Padding(
              padding: const EdgeInsets.only(top:2.0,left: 10),
              child: SvgPicture.asset(rightIconPath,height: 17,),
            ),
          ],
        )),
      ),
    );
  }
}