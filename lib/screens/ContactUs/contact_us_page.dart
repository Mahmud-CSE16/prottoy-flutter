import 'package:animations/animations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/course_arguments.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsPage extends StatefulWidget {
  static const String routeName = "contact_us_page";

  final CourseArguments arguments;

  const ContactUsPage({Key key, this.arguments}) : super(key: key);

  @override
  _ContactUsPageState createState() => _ContactUsPageState();
}

class _ContactUsPageState extends State<ContactUsPage> {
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
                  child: Image.asset(ScreenTopRightBG.getPath("contactUs"),height: 110, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Container(
                    height: 75,
                    child: FittedBox(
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
                          Text("Contact Us", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15,),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 10,),
                    ContactUsWidget(
                      themeProvider: themeProvider,
                      onTap:  (){
                        showModal(
                            context: context,
                            builder: (context){
                              return Dialog(
                                backgroundColor: Colors.transparent,
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                  decoration: BoxDecoration(
                                    color: themeProvider.themeColor().cardColor,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          CancelWidget(onTap: (){
                                            Navigator.pop(context);
                                          },size: 25,)
                                        ],
                                      ),
                                      Text("Chat with us via",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
                                      SizedBox(height: 10,),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          InkWell(onTap: ()async{
                                            const url = 'https://wa.me/+8801300501395';
                                            if (await canLaunch(url)) {
                                              await launch(url);
                                            }
                                          },child: SvgPicture.asset(AppSvg.getPath("whatsApp"),height: 40,)),
                                          SizedBox(width: 20,),
                                          InkWell(onTap:() async{
                                            const url = 'https://m.me/prottoy.com.bd';
                                            if (await canLaunch(url)) {
                                              await launch(url);
                                            }
                                          },child: SvgPicture.asset(AppSvg.getPath("messenger"),height: 40,)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }
                        );
                      },
                      iconData: CupertinoIcons.chat_bubble_text_fill,
                      title: "Chat with us",
                      description: "Feel free to reach out to us",
                    ),
                    SizedBox(height: 20,),
                    ContactUsWidget(
                      themeProvider: themeProvider,
                      onTap: () async{
                        const url = 'tel:+8801300501395';
                        if (await canLaunch(url)) {
                          await launch(url);
                        }
                      },
                      iconData: CupertinoIcons.phone_circle_fill,
                      title: "Call us",
                      description: "+8801300501395",
                    ),
                    SizedBox(height: 20,),
                    ContactUsWidget(
                      themeProvider: themeProvider,
                      onTap: () async{
                        const url = 'mailto:info@prottoy.com.bd';
                        if (await canLaunch(url)) {
                          await launch(url);
                        }
                      },
                      iconData: Icons.email_rounded,
                      title: "Email us",
                      description: "info@prottoy.com.bd",
                    ),
                    SizedBox(height: 20,),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}


class ContactUsWidget extends StatelessWidget {
  const ContactUsWidget({
    Key key,
    @required this.themeProvider,
    @required this.onTap,
    @required this.title,
    @required this.description,
    @required this.iconData,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final Function onTap;
  final String title;
  final String description;
  final IconData iconData;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 13,vertical: 10),
        decoration: BoxDecoration(
            color: AppColor.defaultColor.withOpacity(.4),
            gradient: AppGradient.getColorGradient("default"),
            borderRadius: BorderRadius.circular(10)
        ),
        child: Row(
          children: [
            Icon(iconData,color: themeProvider.themeColor().defaultColor,size: 50,),
            SizedBox(width: 10,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500),),
                  SizedBox(height: 5,),
                  Text(description,style: TextStyle(fontSize: 13),),
                ],
              ),
            ),
            SizedBox(width: 10,),
            RightArrowWidget()
          ],
        ),
      ),
    );
  }
}