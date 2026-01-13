import 'package:animations/animations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';

class ExamDialogs{
  BuildContext context;
  ThemeProvider themeProvider;

  ExamDialogs({@required this.context,@required this.themeProvider});

  //showExitDialog
  Future<dynamic> showExitDialog({String text = "Are you sure to\nclose your exam"}) {
    return showModal(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: themeProvider.themeColor().backgroundColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(text,textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w500),),
              SizedBox(
                height: 25.0,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  DefaultButton(
                    onPressed: (){
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                    },
                    buttonText: "Exit",
                    linearGradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors:  [
                          Color(0xFFF15858),
                          Color(0xFFAE2E2E),
                        ]
                    ),
                  ),
                  SizedBox(width: 20,),
                  DefaultButton(
                    onPressed: (){
                      Navigator.of(context).pop();
                    },
                    buttonText: "Cancel",
                  ),

                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  //showSubmitDialog
  Future<dynamic> showSubmitDialog(Function onSubmit) {
    return showModal(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: themeProvider.themeColor().backgroundColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Are you sure to\nsubmit your answer sheet?',textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w500),),
              SizedBox(
                height: 25.0,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  DefaultButton(
                    onPressed: (){
                      Navigator.of(context).pop();
                    },
                    buttonText: "Cancel",
                    linearGradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors:  [
                          Color(0xFFF15858),
                          Color(0xFFAE2E2E),
                        ]
                    ),
                  ),
                  SizedBox(width: 20,),
                  DefaultButton(
                    onPressed: onSubmit,
                    buttonText: "Submit",
                  ),

                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}