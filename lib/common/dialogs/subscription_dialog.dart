import 'package:animations/animations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/course_register_user.dart';
import 'package:prottoy/models/crash_course.dart';
import 'package:prottoy/services/crash_course_services.dart';
import 'package:prottoy/singleton/balance_singleton.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/singleton/user.dart';
import 'package:prottoy/models/subscription.dart';
import 'package:prottoy/models/subscription_plan.dart';
import 'package:prottoy/models/user_subscription.dart';
import 'package:prottoy/screens/Subscription/thank_you_page.dart';
import 'package:prottoy/screens/Payment/balance_page.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:provider/provider.dart';

import '../snakbar.dart';

class SubscriptionDialog{
  BuildContext context;
  SubscriptionDialog({@required this.context,});

  //showTrialSubscriptionDialog
  Future<dynamic> showTrialSubscriptionDialog(SubscriptionPlan subscriptionPlan) {

    return showModal(
      context: context,
      builder: (context) => TrialSubscriptionDialogWidget(subscriptionPlan: subscriptionPlan,),
    );
  }

  //showTrialSubscriptionDialog
  Future<dynamic> showOfferSubscriptionDialog(Offer offer) {

    return showModal(
      context: context,
      builder: (context) => OfferSubscriptionDialogWidget(offer: offer),
    );
  }

  //courseSubscriptionDialog
  Future<dynamic> showCrashCourseSubscriptionDialog(CrashCourse course, CourseRegisterUser registeredUser) {

    return showModal(
      context: context,
      builder: (context) => CrashCourseSubscriptionDialog(course: course, registeredUser:registeredUser),
    );
  }
}


class TrialSubscriptionDialogWidget extends StatefulWidget {

  TrialSubscriptionDialogWidget({@required this.subscriptionPlan});

  final SubscriptionPlan subscriptionPlan;


  @override
  _TrialSubscriptionDialogWidgetState createState() => _TrialSubscriptionDialogWidgetState();
}

class _TrialSubscriptionDialogWidgetState extends State<TrialSubscriptionDialogWidget> {

  ThemeProvider themeProvider;
  BalanceProvider balanceProvider;

  bool isSubmitting = false;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);
    balanceProvider = Provider.of<BalanceProvider>(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(15.0),
        decoration: BoxDecoration(
          color: themeProvider.themeColor().backgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("App Subscription",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w500),),
            Divider(color: themeProvider.themeColor().defaultColor,),
            Text("Full app subscription price only ${widget.subscriptionPlan.appTrial.discountPrice}৳. Do you want to subscribe now?",textAlign: TextAlign.justify,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 15,fontWeight: FontWeight.w500),),

            if(balanceProvider.getBalance()==null || balanceProvider.getBalance().amount< (widget.subscriptionPlan.appTrial.discountPrice).floor()) Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Insufficient balance",
                      style: TextStyle(color: Colors.red,fontSize: 14,fontWeight: FontWeight.w500),
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.pop(context);
                        Navigator.of(context).pushNamed(BalancePage.routeName);
                      },
                      child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 4),
                          decoration: BoxDecoration(
                              gradient: AppGradient.getColorGradient('red'),
                              borderRadius: BorderRadius.circular(25)
                          ),
                          child: Text("Add Balance", style: TextStyle(color: Colors.white,fontSize: 10,fontWeight: FontWeight.w500),)),
                    )
                  ],
                )
              ],
            ),


            SizedBox(
              height: 25.0,
            ),
            isSubmitting? SpinKitCircle(color: themeProvider.themeColor().defaultColor,) : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DefaultButton(
                  onPressed: (){
                    Navigator.of(context).pop();
                  },
                  buttonText: "No",
                  linearGradient: AppGradient.getColorGradient("red"),
                ),
                DefaultButton(
                  onPressed: () async{

                    if(balanceProvider.getBalance()==null || balanceProvider.getBalance().amount< (widget.subscriptionPlan.appTrial.discountPrice).floor()){
                      Navigator.of(context).pop();
                      showInSnackBar(context, "Insufficient Balance", null,durationInSeconds: 2);
                    }else{

                      setState(() {
                        isSubmitting = true;
                      });

                      DateTime startAt = DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day);
                      DateTime endAt = DateTime(DateTime.now().year,DateTime.now().month+widget.subscriptionPlan.appTrial.subscriptionMonth,DateTime.now().day);

                      UserSubscriptionCourse userSubscriptionCourse = UserSubscriptionCourse(courseId:"app",name: "App",startAt: startAt,endAt: endAt);

                      Subscription subscription = Subscription(userId: CurrentUserProvider().getUser().uid,isRenew: false,amount: widget.subscriptionPlan.appTrial.discountPrice,date: DateTime.now(),course: userSubscriptionCourse,description: "Within trial period subscription");

                      //Subscription
                      bool value = await SubscriptionServices.makeSubscription(subscription);

                      print(value);

                      if(value){
                        Navigator.of(context).pop();
                        Navigator.of(context).pushNamed(ThankYouPage.routeName,arguments: "Full app subscribed for one month.");
                      }else{
                        //Fluttertoast.showToast(msg: "Not Subscribed",gravity: ToastGravity.CENTER);
                        showInSnackBar(context, "Not Subscribed", null,durationInSeconds: 2);
                        Navigator.of(context).pop();
                      }
                    }

                  },
                  buttonText: "Yes",
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}






class OfferSubscriptionDialogWidget extends StatefulWidget {

  OfferSubscriptionDialogWidget({@required this.offer});

  final Offer offer;


  @override
  _OfferSubscriptionDialogWidgetState createState() => _OfferSubscriptionDialogWidgetState();
}

class _OfferSubscriptionDialogWidgetState extends State<OfferSubscriptionDialogWidget> {

  ThemeProvider themeProvider;
  BalanceProvider balanceProvider;

  bool isSubmitting = false;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);
    balanceProvider = Provider.of<BalanceProvider>(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(15.0),
        decoration: BoxDecoration(
          color: themeProvider.themeColor().backgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("App Subscription",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w500),),
            Divider(color: themeProvider.themeColor().defaultColor,),
            Text("Full app subscription price only ${widget.offer.price}৳ for ${widget.offer.months} months. Do you want to subscribe now?",textAlign: TextAlign.justify,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 15,fontWeight: FontWeight.w500),),

            if(balanceProvider.getBalance()==null || balanceProvider.getBalance().amount< (widget.offer.price).floor()) Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Insufficient balance",
                      style: TextStyle(color: Colors.red,fontSize: 14,fontWeight: FontWeight.w500),
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.pop(context);
                        Navigator.of(context).pushNamed(BalancePage.routeName);
                      },
                      child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 4),
                          decoration: BoxDecoration(
                              gradient: AppGradient.getColorGradient('red'),
                              borderRadius: BorderRadius.circular(25)
                          ),
                          child: Text("Add Balance", style: TextStyle(color: Colors.white,fontSize: 10,fontWeight: FontWeight.w500),)),
                    )
                  ],
                )
              ],
            ),


            SizedBox(
              height: 25.0,
            ),
            isSubmitting? SpinKitCircle(color: themeProvider.themeColor().defaultColor,) : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DefaultButton(
                  onPressed: (){
                    Navigator.of(context).pop();
                  },
                  buttonText: "No",
                  linearGradient: AppGradient.getColorGradient("red"),
                ),
                DefaultButton(
                  onPressed: () async{

                    if(balanceProvider.getBalance()==null || balanceProvider.getBalance().amount< (widget.offer.price).floor()){
                      Navigator.of(context).pop();
                      showInSnackBar(context, "Insufficient Balance", null,durationInSeconds: 2);
                    }else{

                      setState(() {
                        isSubmitting = true;
                      });

                      DateTime startAt;
                      DateTime endAt;

                      UserSubscriptionCourse userSubscriptionCourse = SubscriptionProvider().userSubscription.app;

                      //start time
                      if(userSubscriptionCourse!=null && !userSubscriptionCourse.endAt.difference(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day)).isNegative){
                        startAt = userSubscriptionCourse.startAt;
                        endAt = DateTime(userSubscriptionCourse.endAt.year,userSubscriptionCourse.endAt.month+widget.offer.months,userSubscriptionCourse.endAt.day);
                      }else{
                        startAt = DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day);
                        endAt = DateTime(DateTime.now().year,DateTime.now().month+widget.offer.months,DateTime.now().day);
                      }

                      // DateTime startAt = DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day);
                      // DateTime endAt = DateTime(DateTime.now().year,DateTime.now().month+widget.offer.months,DateTime.now().day);

                      userSubscriptionCourse = UserSubscriptionCourse(courseId:"app",name: "App",startAt: startAt,endAt: endAt);

                      Subscription subscription = Subscription(userId: CurrentUserProvider().getUser().uid,isRenew: false,amount: widget.offer.price,date: DateTime.now(),course: userSubscriptionCourse,description: "${widget.offer.offerTitle}");

                      //Subscription
                      bool value = await SubscriptionServices.makeSubscription(subscription);

                      print(value);

                      if(value){
                        Navigator.of(context).pop();
                        Navigator.of(context).pushNamed(ThankYouPage.routeName,arguments: "Full app subscribed for ${widget.offer.months} months.");
                        SubscriptionServices.addOfferSubscriber(widget.offer.id);
                      }else{
                        //Fluttertoast.showToast(msg: "Not Subscribed",gravity: ToastGravity.CENTER);
                        showInSnackBar(context, "Not Subscribed", null,durationInSeconds: 2);
                        Navigator.of(context).pop();
                      }
                    }

                  },
                  buttonText: "Yes",
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}




class CrashCourseSubscriptionDialog extends StatefulWidget {
  const CrashCourseSubscriptionDialog({@required this.course,@required this.registeredUser});

  final CrashCourse course;
  final CourseRegisterUser registeredUser;

  @override
  _CrashCourseSubscriptionDialogState createState() => _CrashCourseSubscriptionDialogState();
}

class _CrashCourseSubscriptionDialogState extends State<CrashCourseSubscriptionDialog> {
  ThemeProvider themeProvider;
  BalanceProvider balanceProvider;

  bool isSubmitting = false;
  bool isSubscribeStep = false;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);
    balanceProvider = Provider.of<BalanceProvider>(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(15.0),
        decoration: BoxDecoration(
          color: themeProvider.themeColor().backgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("${widget.course.title}",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w500),),
            Divider(color: themeProvider.themeColor().defaultColor,),
            if(!isSubscribeStep) Text("This content is premium. You need to subscribe by ${widget.course.amount}৳. Do you want to subscribe now?",textAlign: TextAlign.justify,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 15,fontWeight: FontWeight.w500),),

            if(isSubscribeStep) Container(
              margin: EdgeInsets.all(7),
              alignment: Alignment.center,
              child: Text("Total Price: ${widget.course.amount} BDT",textAlign: TextAlign.justify,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 17,fontWeight: FontWeight.w600),),
            ),
            if(isSubscribeStep) if(balanceProvider.getBalance()==null || balanceProvider.getBalance().amount< (widget.course.amount).floor()) Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Insufficient balance",
                      style: TextStyle(color: Colors.red,fontSize: 14,fontWeight: FontWeight.w500),
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.pop(context);
                        Navigator.of(context).pushNamed(BalancePage.routeName);
                      },
                      child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 4),
                          decoration: BoxDecoration(
                              gradient: AppGradient.getColorGradient('red'),
                              borderRadius: BorderRadius.circular(25)
                          ),
                          child: Text("Add Balance", style: TextStyle(color: Colors.white,fontSize: 10,fontWeight: FontWeight.w500),)),
                    )
                  ],
                )
              ],
            ),


            SizedBox(
              height: 25.0,
            ),
            isSubmitting? SpinKitCircle(color: themeProvider.themeColor().defaultColor,) : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DefaultButton(
                  onPressed: (){
                    Navigator.of(context).pop();
                  },
                  buttonText: "Cancel",
                  linearGradient: AppGradient.getColorGradient("red"),
                ),

                if(!isSubscribeStep)DefaultButton(
                  onPressed: () async{

                    setState(() {
                      isSubscribeStep = true;
                    });

                  },
                  buttonText: "Continue",
                ),

                if(isSubscribeStep)DefaultButton(
                  onPressed: () async{

                    if(balanceProvider.getBalance()==null || balanceProvider.getBalance().amount< (widget.course.amount).floor()){
                      Navigator.of(context).pop();
                      showInSnackBar(context, "Insufficient Balance", null,durationInSeconds: 2);
                    }else{

                      setState(() {
                        isSubmitting = true;
                      });

                      //update registered user
                      this.widget.registeredUser.amount = this.widget.course.amount;
                      this.widget.registeredUser.isPaid = true;

                      //Subscription
                      bool value = await CrashCourseServices.courseSubscribe(widget.course.id, widget.registeredUser);

                      print(value);

                      if(value){
                        Navigator.of(context).pop();
                        Navigator.of(context).pushNamed(ThankYouPage.routeName,arguments: "${widget.course.title} subscribed successfully");
                      }else{
                        Navigator.of(context).pop();
                        showInSnackBar(context, "Not Subscribed", null,durationInSeconds: 2);
                      }
                    }

                  },
                  buttonText: "Purchase",
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
