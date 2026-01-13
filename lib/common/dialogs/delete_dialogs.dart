import 'package:animations/animations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:provider/provider.dart';

class DeleteDialogs{
  BuildContext context;
  DeleteDialogs({@required this.context});

  ThemeProvider themeProvider;

  //showDeleteDialog
  Future<dynamic> showDialog({String text = "Do you want to delete", String onDeleteText = "Delete", Function onDelete}) {

    themeProvider = Provider.of<ThemeProvider>(context,listen: false);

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
              Text(text,textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 15,fontWeight: FontWeight.w500),),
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
                  ),
                  SizedBox(width: 20,),
                  DefaultButton(
                    onPressed: onDelete,
                    buttonText: onDeleteText,
                    linearGradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors:  [
                          Color(0xFFF15858),
                          Color(0xFFAE2E2E),
                        ]
                    ),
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