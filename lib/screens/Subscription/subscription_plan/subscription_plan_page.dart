import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/subscription_plan_card.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/course_subscription.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/models/subscription_plan.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:provider/provider.dart';

import 'app_subscription_plan_widget.dart';

class SubscriptionPlanPage extends StatefulWidget {
  static const String routeName = "SubscriptionPlanPage";

  @override
  _SubscriptionPlanPageState createState() => _SubscriptionPlanPageState();
}

class _SubscriptionPlanPageState extends State<SubscriptionPlanPage> {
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
                          Text("Course Plans", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5,),
          Expanded(
            child: SingleChildScrollView(
              child: //Subscription listener
              Column(
                children: [
                  StreamBuilder(
                    stream: SubscriptionServices.getOffers(),
                    builder: (context,snapshot){

                      APIResponse<List<Offer>> apiResponse = snapshot.data;

                      if(!snapshot.hasError && apiResponse != null) {
                        List<Offer> offers = apiResponse.data;

                        if(offers!=null && offers.isNotEmpty){

                          return Container(
                            padding: EdgeInsets.symmetric(horizontal: 15,),
                            margin: EdgeInsets.only(top: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text("Offers", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 18, fontWeight: FontWeight.w500),),
                                SizedBox(height: 5,),
                                Column(
                                  children: offers.map((offer){
                                    return SubscriptionOfferCard(offer: offer, themeProvider: themeProvider);
                                  }).toList(),
                                ),
                                Divider(color: themeProvider.themeColor().defaultColor.withOpacity(.7),height: 30,)
                              ],
                            ),
                          );

                        }else{
                          return SizedBox();
                        }

                      }else{
                        return SizedBox();
                      }
                    },
                  ),
                  // StreamBuilder(
                  //   stream: SubscriptionServices.getSubscriptionPlan(),
                  //   builder: (context,snapshot){
                  //
                  //     APIResponse apiResponse = snapshot.data;
                  //
                  //     if(snapshot.data != null && apiResponse != null) {
                  //       SubscriptionPlan subscriptionPlan = apiResponse.data;
                  //
                  //        if(subscriptionPlan!=null){
                  //          return Column(
                  //            children: [
                  //              if(subscriptionPlan.app!=null) AppSubscriptionPlanWidget(subscriptionPlan: subscriptionPlan,isAlreadySubscribed: subscriptionProvider.getUserSubscription()!=null &&  subscriptionProvider.getUserSubscription().app!=null,),
                  //            ],
                  //          );
                  //        }
                  //     }
                  //
                  //     return SizedBox();
                  //   },
                  // ),
                  StreamBuilder(
                    stream: SubscriptionServices.getSubscriptionCourses(),
                    builder: (context,snapshot){

                      APIResponse<List<CourseSubscription>> apiResponse = snapshot.data;

                      if(!snapshot.hasError && apiResponse != null) {
                        List<CourseSubscription> courses = apiResponse.data;

                        if(courses!=null && courses.isNotEmpty){

                          return Container(
                            padding: EdgeInsets.symmetric(horizontal: 15,),
                            margin: EdgeInsets.only(top: 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Text("Courses", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 18, fontWeight: FontWeight.w500),),
                                SizedBox(height: 5,),
                                Column(
                                  children: courses.map((course){
                                    return SubscriptionCourseCard(course: course, themeProvider: themeProvider);
                                  }).toList(),
                                ),
                                Divider(color: themeProvider.themeColor().defaultColor.withOpacity(.7),height: 30,)
                              ],
                            ),
                          );

                        }else{
                          return SizedBox();
                        }

                      }else{
                        return SizedBox();
                      }
                    },
                  ),
                  SizedBox(height: 20,),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}