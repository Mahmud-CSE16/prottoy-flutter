import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/hsc_course_section.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/common_provider.dart';
import 'package:prottoy/singleton/monthly_provider.dart';
import 'package:prottoy/screens/Courses/course_chapter_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:provider/provider.dart';

class CourseSubjectsPage extends StatefulWidget {
  static const String routeName = "course_subjects_page";

  final String courseLevel;

  CourseSubjectsPage({this.courseLevel});

  @override
  _CourseSubjectsPageState createState() => _CourseSubjectsPageState();
}

class _CourseSubjectsPageState extends State<CourseSubjectsPage> {
  ThemeProvider themeProvider;
  MonthlyProvider monthlyProvider;
  CommonProvider appSettingsProvider;


  @override
  void initState() {
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);
    monthlyProvider = Provider.of<MonthlyProvider>(context);
    appSettingsProvider = Provider.of<CommonProvider>(context);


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
                  child: Image.asset(ScreenTopRightBG.getPath("interactiveCourses"),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: AppGradient.getColorGradient("interactiveCourses"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("Interactive Courses (${widget.courseLevel})", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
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
              width: double.infinity,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if(!isPremiumUser() && !isInTrail()) InkWell(
                      onTap: (){
                        Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 7,vertical: 10),
                        margin: EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                          color: themeProvider.themeColor().cardColor.withOpacity(.7),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: themeProvider.themeColor().smallShadow
                        ),
                        child: Column(
                          children: [
                            RichText(
                              textAlign:  TextAlign.center,
                              text: TextSpan(
                                  style: TextStyle(fontSize: 12,color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
                                  children: [
                                    // if(monthlyProvider.getUserMonthly().watchedVideos != null && monthlyProvider.getUserMonthly().watchedVideos.isNotEmpty) TextSpan(
                                    //   text: isCrossedWatchLimit()? "You have crossed monthly ${appSettingsProvider.getAppSettings().freeMonthlyVideoLimit??30} videos limit. Now, you can see just previously watched video this month.\n" : "You have already watched ${monthlyProvider.getUserMonthly().watchedVideos.length} FREE classes of this month. Only ${(appSettingsProvider.getAppSettings().freeMonthlyVideoLimit??30) - monthlyProvider.getUserMonthly().watchedVideos.length} FREE classes remain.\n",style: TextStyle(color: AppColor.green,fontSize: 14,fontWeight: FontWeight.w400),
                                    // ),
                                    TextSpan(
                                      text: "To get unlimited access subscribe one of our subscription plans.",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 14,fontWeight: FontWeight.w300),
                                    ),
                                  ]
                              ),
                            ),
                            SizedBox(height: 5,),
                            Container(
                              margin: EdgeInsets.only(right: 20),
                              padding: EdgeInsets.symmetric(horizontal: 17,vertical: 3),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: AppGradient.getColorGradient("default"),
                                //border: Border.all(color: AppColor.defaultColorLight,width: 1),
                              ),
                              child: Text("See Subscription Plan",style: TextStyle(fontSize: 12,color: themeProvider.themeColor().textColor,fontWeight: FontWeight.w500),),
                            )
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    if(widget.courseLevel == "HSC")Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                        child: HSCCourseSection(themeProvider: themeProvider)),
                    SizedBox(height: 60,),
                    if(!isPremiumUser()) InkWell(
                      onTap: (){
                        Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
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
                              padding: EdgeInsets.symmetric(horizontal: 15,vertical: 0),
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
                                      Text("To watch course videos\nSubscribe now",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 13,fontWeight: FontWeight.w500),),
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
                    SizedBox(height: 15,),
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
