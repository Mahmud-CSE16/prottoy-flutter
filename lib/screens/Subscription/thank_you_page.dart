import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:provider/provider.dart';

class ThankYouPage extends StatefulWidget {
  static const String routeName = "ThankYouPage";

  final String text;

  ThankYouPage({@required this.text});

  @override
  _ThankYouPageState createState() => _ThankYouPageState();
}

class _ThankYouPageState extends State<ThankYouPage> {
  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);


    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 110,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("default"),height: 110, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LeftArrowWidget(
                        gradient: AppGradient.getColorGradient("default"),
                        onTap: (){
                          Navigator.of(context).pop();
                        },
                      ),
                      SizedBox(height: 15,),
                      //Text("My Courses", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15,),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 10,),
                      SvgPicture.asset(AppSvg.getPath("thank-you"),width: 300,),
                      SizedBox(height: 30,),
                      Text(widget.text,textAlign: TextAlign.center,style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
                      SizedBox(height: 20,),
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}