import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/course_subscription_card.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/screens/Subscription/payment/app_subscription_payment_page.dart';
import 'package:prottoy/screens/Subscription/subscription_history_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/course_details_page.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:provider/provider.dart';

class MyCoursesPage extends StatefulWidget {
  static const String routeName = "MyCoursesPage";

  @override
  _MyCoursesPageState createState() => _MyCoursesPageState();
}

class _MyCoursesPageState extends State<MyCoursesPage> {
  ThemeProvider themeProvider;
  SubscriptionProvider subscriptionProvider;

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);
    subscriptionProvider = Provider.of<SubscriptionProvider>(context);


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
                          Text("My Courses", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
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
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 10,),
                    InkWell(
                      onTap: (){
                        Navigator.pushNamed(context, SubscriptionPlanPage.routeName);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: themeProvider.themeColor().cardColor,
                          boxShadow: themeProvider.themeColor().wideShadow,
                        ),
                        child: Row(
                          children: [
                            Image.asset(AppImage.getPath("subscription"),height: 60,width:60,),
                            SizedBox(width: 5,),
                            Expanded(child: Align(alignment: Alignment.centerLeft,child: Text("Course Plans", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18, fontWeight: FontWeight.w500),))),
                            RightArrowWidget(),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    if(subscriptionProvider.getUserSubscription()!=null && subscriptionProvider.getUserSubscription().app != null)Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("App Subscription", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 18, fontWeight: FontWeight.w500),),
                        SizedBox(height: 5,),
                        InkWell(
                          onTap: (){
                            Navigator.of(context).push(MaterialPageRoute(builder: (context) => AppSubscriptionPaymentPage(subscriptionPlan:SubscriptionPlanProvider().subscriptionPlan)));
                          },
                          child: CoursesSubscriptionCard(course: subscriptionProvider.getUserSubscription().app, themeProvider: themeProvider),
                        ),
                        SizedBox(height: 20,),
                      ],
                    ),
                    if(subscriptionProvider.getUserSubscription()!=null && subscriptionProvider.getUserSubscription().courses != null)Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Subjects", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 18, fontWeight: FontWeight.w500),),
                        SizedBox(height: 5,),
                        Column(
                          children: subscriptionProvider.getUserSubscription().courses.values.map((course){
                            return InkWell(
                              onTap: (){
                                Navigator.pushNamed(context, CourseDetailsPage.routeName,arguments: course.courseId);
                              },
                              child:  CoursesSubscriptionCard(course: course, themeProvider: themeProvider)
                            );
                          }).toList(),
                        ),
                        SizedBox(height: 20,),
                      ],
                    ),
                    if(subscriptionProvider.getUserSubscription()!=null && subscriptionProvider.getUserSubscription().questionBank != null)Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Question Bank", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 18, fontWeight: FontWeight.w500),),
                        SizedBox(height: 5,),
                        CoursesSubscriptionCard(course: subscriptionProvider.getUserSubscription().questionBank, themeProvider: themeProvider),
                        SizedBox(height: 20,),
                      ],
                    ),
                    SizedBox(height: 20,),
                    Center(
                      child: SizedBox(width: 230,child: DefaultButton(onPressed: (){
                        Navigator.of(context).pushNamed(SubscriptionHistoryPage.routeName);
                      }, buttonText: "◄  Subscription History  ►")),
                    ),
                    SizedBox(height: 20,)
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