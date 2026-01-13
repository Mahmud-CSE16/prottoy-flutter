import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/course_arguments.dart';
import 'package:prottoy/screens/Courses/course_page.dart';
import 'package:prottoy/screens/Courses/course_subjects_page.dart';
import 'package:provider/provider.dart';

class BadgesPage extends StatefulWidget {
  static const String routeName = "BadgesPage";

  final CourseArguments arguments;

  const BadgesPage({Key key, this.arguments}) : super(key: key);

  @override
  _BadgesPageState createState() => _BadgesPageState();
}

class _BadgesPageState extends State<BadgesPage> {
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
                  child: Image.asset(ScreenTopRightBG.getPath("badges"),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0xFF6612BB),
                                Color(0xFFF42DB1),
                              ]
                            ),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("Badges", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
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
            child: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //Text("All Badges",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
                    SizedBox(height: 5,),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Image.asset(BadgeIcon.getPath("Prodigy"),width: 100,),
                            SizedBox(width: 10,),
                            Text("< 1000",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500),),
                          ],
                        ),
                        SizedBox(height: 5,),
                        Row(
                          children: [
                            Image.asset(BadgeIcon.getPath("Scholar"),width: 100,),
                            SizedBox(width: 10,),
                            Text(">= 1000",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500),),
                          ],
                        ),
                        SizedBox(height: 5,),
                        Row(
                          children: [
                            Image.asset(BadgeIcon.getPath("Genius"),width: 100,),
                            SizedBox(width: 10,),
                            Text(">= 2000",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500),),
                          ],
                        ),
                        SizedBox(height: 5,),
                        Row(
                          children: [
                            Image.asset(BadgeIcon.getPath("Expert"),width: 100,),
                            SizedBox(width: 10,),
                            Text(">= 5000",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500),),
                          ],
                        ),
                        SizedBox(height: 5,),
                        Row(
                          children: [
                            Image.asset(BadgeIcon.getPath("Wizard"),width: 100,),
                            SizedBox(width: 10,),
                            Text(">= 10000",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500),),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 25,),
                    InkWell(
                      onTap: (){
                        Navigator.of(context).pushNamed(CourseSubjectsPage.routeName,arguments: "HSC");
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 0),
                        decoration: BoxDecoration(
                          color: themeProvider.themeColor().cardColor,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: themeProvider.themeColor().wideShadow,
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 0,
                              right: 0,
                              child:  ClipRRect(
                                  borderRadius: BorderRadius.only(topRight: Radius.circular(10)),
                                  child: Image.asset(ScreenTopRightBG.getPath("default"),height: 45,)),
                            ),
                            Container(
                              height: 80,
                              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 0),
                              child: Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(15),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: AppGradient.getColorGradient("default"),
                                      boxShadow: themeProvider.themeColor().wideShadow,
                                    ),
                                    child:  SvgPicture.asset(HomeFeatureIcon.getPath("interactiveCourses"),color: Colors.white,height: 25,),
                                  ),
                                  SizedBox(width: 10,),
                                  Row(
                                    children: [
                                      Text("Keep learning more topics\nto continue your progress",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 13,fontWeight: FontWeight.w500),),
                                      SizedBox(width: 15,),
                                      RightArrowWidget(
                                        size: 30,
                                        gradient: AppGradient.getColorGradient("default"),),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 30,)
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