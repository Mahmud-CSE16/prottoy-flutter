import 'package:animations/animations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateDialog{
  BuildContext context;
  UpdateDialog({@required this.context});
  
  ThemeProvider themeProvider;

  //showDeleteDialog
  Future<dynamic> showDialog({String text = "New version is available.\nPlease update the app."}) {

    themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    
    return showModal(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: WillPopScope(
          onWillPop: ()async{return false;},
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
                SizedBox(height: 15,),
                SvgPicture.asset("assets/svgs/update.svg",height: 60,),
                SizedBox(height: 25,),
                Text(text,textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 15,fontWeight: FontWeight.w500),),
                SizedBox(
                  height: 25.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 150,
                      child: DefaultButton(
                        onPressed: () async{
                          const url = 'https://play.google.com/store/apps/details?id=bd.com.prottoy';
                          if (await canLaunch(url)) {
                            await launch(url);
                          } else {
                            //throw 'Could not launch $url';
                          }
                        },
                        buttonText: "◄  Update  ►",
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}