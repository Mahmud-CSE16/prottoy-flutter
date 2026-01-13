import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:provider/provider.dart';

class DefaultDialogs{
  BuildContext context;
  DefaultDialogs({@required this.context});

  ThemeProvider themeProvider;

  //showDeleteDialog
  Future<dynamic> showDialog({String title,String text = "Stay with Prottoy", String onSubmitText = "Submit", Function onSubmit}) {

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
              if(title!=null)Column(
                children: [
                  Text(title,textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w600),),
                  Divider(color: themeProvider.themeColor().defaultColor,height: 20,),
                ],
              ),
              Center(child: Text(text,textAlign: TextAlign.justify,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 14,fontWeight: FontWeight.w500),)),
              SizedBox(
                height: 25.0,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DefaultButton(
                    onPressed: (){
                      Navigator.of(context).pop();
                    },
                    buttonText: "Cancel",
                    linearGradient: AppGradient.getColorGradient("red"),
                  ),
                  DefaultButton(
                    onPressed: onSubmit,
                    buttonText: onSubmitText,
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