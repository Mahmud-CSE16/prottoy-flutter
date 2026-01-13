import 'package:flutter/material.dart';

class QuestionOptionButton extends StatelessWidget {
  
  final Function onTap;
  final String buttonText;
  final Gradient buttonGradient;
  final Color buttonBorderColor;
  final Color textColor;


  QuestionOptionButton({@required this.onTap,@required this.buttonText,@required this.buttonGradient,@required this.buttonBorderColor,@required this.textColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 40.0,
        width: 40.0,
        decoration: BoxDecoration(
          color:Colors.white,
          gradient: buttonGradient,
          shape: BoxShape.circle,
          border: Border.all(color: buttonBorderColor, width: 2.0),
        ),
        child: Center(
            child: FittedBox(
              child: Text(
                buttonText,
                style: TextStyle(
                    color: textColor,
                    fontSize: 25,
                    fontWeight: FontWeight.w500),
              ),
            )),
      ),
    );
  }
}
