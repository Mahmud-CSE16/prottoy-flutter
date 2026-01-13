// import 'package:animations/animations.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
// import 'package:intl/intl.dart';
// import 'package:prottoy/common/commons.dart';
// import 'package:prottoy/common/components/components.dart';
// import 'package:prottoy/common/components/course_subscription_card.dart';
// import 'package:prottoy/common/providers/providers.dart';
// import 'package:prottoy/singleton/balance_singleton.dart';
// import 'package:prottoy/singleton/singletons.dart';
// import 'package:prottoy/singleton/subscription_singleton.dart';
// import 'package:prottoy/models/subscription.dart';
// import 'package:prottoy/models/subscription_plan.dart';
// import 'package:prottoy/models/user_subscription.dart';
// import 'package:prottoy/screens/Subscription/thank_you_page.dart';
// import 'package:prottoy/screens/Payment/balance_page.dart';
// import 'package:prottoy/services/subscription_services.dart';
// import 'package:provider/provider.dart';
//
// class RenewPage extends StatefulWidget {
//   static const String routeName = "RenewPage";
//
//   final SubscriptionPlanCourse course;
//
//   RenewPage({@required this.course});
//
//   @override
//   _RenewPageState createState() => _RenewPageState();
// }
//
// class _RenewPageState extends State<RenewPage> {
//   ThemeProvider themeProvider;
//   SubscriptionProvider subscriptionProvider;
//   UserSubscriptionCourse userSubscriptionCourse;
//
//
//   BalanceProvider balanceProvider;
//   GlobalKey<FormState> monthsFormKey = GlobalKey<FormState>();
//   TextEditingController monthsController = TextEditingController();
//   GlobalKey<FormState> promoCodeFormKey = GlobalKey<FormState>();
//   TextEditingController promoCodeController = TextEditingController();
//
//   Widget promoCodeWidget;
//   String promoCodeId;
//
//   int months = 1;
//   double amount;
//   double discountRate=0;
//
//   DateTime startAt;
//   DateTime endAt;
//
//   bool isCurrentSubscriptionExpired=true;
//   bool isPromoCodeApplied = false;
//   bool isSubmit = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     monthsController.text =  months.toString();
//     amount = (widget.course.price-widget.course.price*(widget.course.discountRate/100)).floor().toDouble();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     //init theme provider
//     themeProvider = Provider.of<ThemeProvider>(context);
//     subscriptionProvider = Provider.of<SubscriptionProvider>(context);
//
//     balanceProvider = Provider.of<BalanceProvider>(context);
//
//
//     //get current subscription
//     if(widget.course.id == "app"){
//       userSubscriptionCourse = subscriptionProvider.getUserSubscription().app;
//     }else if(widget.course.id == "questionBank"){
//       userSubscriptionCourse = subscriptionProvider.getUserSubscription().questionBank;
//     }else{
//       userSubscriptionCourse = subscriptionProvider.getUserSubscription().subjects[widget.course.id];
//     }
//
//     //start time
//     if(userSubscriptionCourse!=null && !userSubscriptionCourse.endAt.difference(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day)).isNegative){
//       isCurrentSubscriptionExpired = false;
//       startAt = userSubscriptionCourse.endAt.add(Duration(days: 1));
//       endAt = DateTime(startAt.year,startAt.month+months,startAt.day);
//     }else{
//       isCurrentSubscriptionExpired = true;
//       startAt = DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day);
//       endAt = DateTime(DateTime.now().year,DateTime.now().month+months,DateTime.now().day);
//     }
//
//     return Scaffold(
//       body: Column(
//         children: [
//           Container(
//             height: 110,
//             child: Stack(
//               children: [
//                 Positioned(
//                   top: 0,
//                   right: 0,
//                   child: Image.asset(ScreenTopRightBG.getPath("default"),height: 110, fit: BoxFit.fitHeight,),
//                 ),
//                 Positioned(
//                   top: 35,
//                   left: 15,
//                   child: LeftArrowWidget(
//                     gradient: AppGradient.getColorGradient("default"),
//                     onTap: (){
//                       Navigator.of(context).pop();
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               child: Container(
//                 margin: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text("Current Subscription", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.75),fontSize: 18,fontWeight: FontWeight.w500),),
//                         CoursesSubscriptionCard(course: userSubscriptionCourse, themeProvider: themeProvider),
//                       ],
//                     ),
//                     SizedBox(height: 20,),
//                     Text("Renew For", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.75), fontSize: 18, fontWeight: FontWeight.w500),),
//                     SizedBox(height: 10,),
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
//                       decoration: BoxDecoration(
//                         color: themeProvider.themeColor().cardColor,
//                         borderRadius: BorderRadius.circular(10),
//                         boxShadow: themeProvider.themeColor().wideShadow,
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.stretch,
//                         children: [
//                           Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text(widget.course.name,style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
//                               Column(
//                                 children: [
//                                   Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     crossAxisAlignment: CrossAxisAlignment.end,
//                                     children: [
//                                       Text("${(widget.course.price-widget.course.price*(widget.course.discountRate/100)).floor()} ৳", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 20, fontWeight: FontWeight.w500),),
//                                       Text(" -${(widget.course.discountRate).floor()}%", style: TextStyle(color: AppColor.green,fontSize: 13,fontWeight: FontWeight.w600),),
//                                     ],
//                                   ),
//                                   Text("${(widget.course.price).floor()}",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.5),fontSize: 15,decoration: TextDecoration.lineThrough,fontWeight: FontWeight.w500),),
//                                 ],
//                               )
//                             ],
//                           ),
//                           Divider(),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   Icon(CupertinoIcons.calendar_badge_plus,size: 17,),
//                                   SizedBox(width: 5,),
//                                   Text("Start: ${DateFormat("dd MMM, yyyy").format(startAt)}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 13, fontWeight: FontWeight.w500),),
//                                 ],
//                               ),
//                               SizedBox(width: 10,),
//                               Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   Icon(CupertinoIcons.calendar_badge_minus,size: 17,),
//                                   SizedBox(width: 5,),
//                                   Text("End: ${DateFormat("dd MMM, yyyy").format(endAt)}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color:themeProvider.themeColor().textColor,fontSize: 13, fontWeight: FontWeight.w500),)
//                                 ],
//                               ),
//                             ],
//                           ),
//                           SizedBox(height: 20,),
//                           Row(
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               Text("Renew period (months) : ", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color:themeProvider.themeColor().textColor,fontSize: 13, fontWeight: FontWeight.w500),),
//                               Expanded(
//                                 child: Form(
//                                   key: monthsFormKey,
//                                   child: CustomTextFormField(
//                                     controller: monthsController,
//                                     themeProvider: themeProvider,
//                                     enabled: true,
//                                     validator: (value){
//                                       months = int.tryParse(value)??0;
//
//                                       int totalPrice = (amount-amount*(discountRate/100)).floor();
//                                       if(months==0){
//                                         return "Please enter 1 to 24";
//                                       }else if( totalPrice !=0 && (months<1 || months>12)){
//                                         return "Please enter 1 to 24";
//                                       }else if(totalPrice == 0 && months>1){
//
//                                         // WidgetsBinding.instance.addPostFrameCallback((_){
//                                         //   monthsController.text = 1.toString();
//                                         // });
//                                         return "Free subscription for 1 month";
//
//                                       }
//                                       return null;
//                                     },
//                                     labelAndHintText: 'Months',
//                                     keyboardType:TextInputType.number,
//                                     prefixIcon: null,
//                                     onChanged: (value){
//                                       setState(() {
//                                         months = int.parse(value);
//                                         amount = ((widget.course.price-widget.course.price*(widget.course.discountRate/100)).floor()*months).toDouble();
//                                         endAt = DateTime(DateTime.now().year,DateTime.now().month+months,DateTime.now().day);
//                                       });
//                                     }
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Divider(thickness: 2,height: 30,),
//                           StreamBuilder(
//                               stream: SubscriptionServices.getUserDiscountRate(),
//                               builder: (context,snapshot){
//
//                                 if(snapshot.data != null) {
//                                   //print(snapshot.data.data()["Campus Ambassador"]);
//
//                                   if(snapshot.data.data()[CurrentUserProvider().getUser().userType]!=null){
//
//                                     WidgetsBinding.instance.addPostFrameCallback((_){
//
//                                       setState(() {
//                                         discountRate = snapshot.data.data()[CurrentUserProvider().getUser().userType]*1.0;
//                                         promoCodeId = CurrentUserProvider().getUser().userType;
//                                       });
//
//                                     });
//
//
//                                     return Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         RichText(
//                                           text: TextSpan(
//                                             style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
//                                             children: [
//                                               TextSpan(
//                                                 text: "You are one of our "
//                                               ),
//                                               TextSpan(
//                                                   text: "${CurrentUserProvider().getUser().userType}",style: TextStyle(fontSize: 16,color: AppColor.green,fontWeight: FontWeight.w500),
//                                               ),
//                                               TextSpan(
//                                                   text: ". So, you will get "
//                                               ),
//                                               TextSpan(
//                                                   text: "${snapshot.data.data()[CurrentUserProvider().getUser().userType]}%", style: TextStyle(fontSize: 17,color: AppColor.green,fontWeight: FontWeight.w500),
//                                               ),
//                                               TextSpan(
//                                                   text: " discount."
//                                               ),
//                                             ]
//                                           ),
//                                         ),
//                                         Divider(thickness: 2,height: 30,),
//                                       ],
//                                     );
//                                   }else{
//                                     return Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Row(
//                                           children: [
//                                             Expanded(
//                                               child: Form(
//                                                 key: promoCodeFormKey,
//                                                 child: CustomTextFormField(
//                                                     controller: promoCodeController,
//                                                     themeProvider: themeProvider,
//                                                     enabled: true,
//                                                     validator: (value){
//                                                       if(value.isEmpty){
//                                                         return "Field can't be empty";
//                                                       }
//                                                       return null;
//                                                     },
//                                                     labelAndHintText: 'Promo Code',
//                                                     keyboardType:TextInputType.text,
//                                                     prefixIcon: null,
//                                                     onChanged: (value){}
//                                                 ),
//                                               ),
//                                             ),
//                                             isPromoCodeApplied? SpinKitCircle(color: themeProvider.themeColor().defaultColor,)
//
//                                             : DefaultButton(onPressed: () async{
//
//                                               if(promoCodeFormKey.currentState.validate()) {
//
//                                                 WidgetsBinding.instance
//                                                     .addPostFrameCallback((_) {
//                                                   setState(() {
//                                                     isPromoCodeApplied = true;
//                                                   });
//                                                 });
//
//                                                 await SubscriptionServices.getPromoCode(promoCodeController.text).then((promoCode){
//
//                                                   if(promoCode != null){
//                                                     if(promoCode.expiryDate.compareTo(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day))<0){
//                                                       setState(() {
//                                                         //discount rate
//                                                         discountRate = 0;
//                                                         promoCodeId = "";
//
//                                                         promoCodeWidget =  RichText(
//                                                           text: TextSpan(
//                                                               style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
//                                                               children: [
//                                                                 TextSpan(
//                                                                     text: "This promo code is "
//                                                                 ),
//                                                                 TextSpan(
//                                                                   text: "Expired",style: TextStyle(color: AppColor.red,fontWeight: FontWeight.w500),
//                                                                 ),
//                                                                 TextSpan(
//                                                                     text: "."
//                                                                 ),
//                                                               ]
//                                                           ),
//                                                         );
//                                                       });
//                                                     }else{
//                                                       setState(() {
//                                                         //discount rate
//                                                         discountRate = promoCode.discountRate;
//                                                         promoCodeId = promoCode.id;
//
//                                                         promoCodeWidget =  RichText(
//                                                           text: TextSpan(
//                                                               style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
//                                                               children: [
//                                                                 TextSpan(
//                                                                   text: "${promoCode.discountRate.floor()}%",style: TextStyle(fontSize: 19,color: AppColor.green,fontWeight: FontWeight.w500),
//                                                                 ),
//                                                                 TextSpan(
//                                                                     text: " discount applied by this promo code."
//                                                                 ),
//                                                               ]
//                                                           ),
//                                                         );
//                                                       });
//                                                     }
//                                                   }else{
//                                                    setState(() {
//                                                      //discount rate
//                                                      discountRate = 0;
//                                                      promoCodeId = "";
//
//                                                      promoCodeWidget =  RichText(
//                                                        text: TextSpan(
//                                                            style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
//                                                            children: [
//                                                              TextSpan(
//                                                                  text: "This promo code is "
//                                                              ),
//                                                              TextSpan(
//                                                                text: "Invalid",style: TextStyle(color: AppColor.red,fontWeight: FontWeight.w500),
//                                                              ),
//                                                              TextSpan(
//                                                                  text: "."
//                                                              ),
//                                                            ]
//                                                        ),
//                                                      );
//                                                    });
//                                                   }
//                                                 });
//
//                                                 WidgetsBinding.instance
//                                                     .addPostFrameCallback((_) {
//                                                   setState(() {
//                                                     isPromoCodeApplied = false;
//                                                   });
//                                                 });
//
//
//                                               }
//
//                                             }, buttonText: "Apply"),
//                                           ],
//                                         ),
//                                         if(promoCodeWidget != null) Padding(
//                                           padding: const EdgeInsets.only(top: 8),
//                                           child: promoCodeWidget,
//                                         ),
//                                         Divider(thickness: 2,height: 30,),
//                                       ],
//                                     );
//                                   }
//                                 }
//
//                                 return SizedBox();
//                               },
//                           ),
//                           SizedBox(height: 10,),
//                           Row(
//                             mainAxisSize: MainAxisSize.min,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               Text("Total Price: ", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 14, fontWeight: FontWeight.w300),),
//                               Text("${(amount-amount*(discountRate/100)).floor()} ৳", style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
//                               if(balanceProvider.getBalance()==null || (balanceProvider.getBalance().amount<=(amount-amount*(discountRate/100)).floor())) Expanded(child: Padding(
//                                 padding: const EdgeInsets.only(left:8.0),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.end,
//                                   children: [
//                                     Text(
//                                       "Insufficient balance",
//                                       style: TextStyle(color: Colors.red,fontSize: 12,fontWeight: FontWeight.w500),
//                                     ),
//                                     SizedBox(height: 5,),
//                                     InkWell(
//                                       onTap: (){
//                                         Navigator.of(context).pushNamed(BalancePage.routeName);
//                                       },
//                                       child: Container(
//                                           padding: EdgeInsets.symmetric(horizontal: 17,vertical: 5),
//                                           decoration: BoxDecoration(
//                                               gradient: AppGradient.getColorGradient('red'),
//                                               borderRadius: BorderRadius.circular(25)
//                                           ),
//                                           child: Text("Add Balance", style: TextStyle(color: Colors.white,fontSize: 12,fontWeight: FontWeight.w500),)),
//                                     )
//                                   ],
//                                 )
//                               )),
//                             ],
//                           ),
//                           SizedBox(height: 30,),
//                           isSubmit?SpinKitCircle(color: themeProvider.themeColor().defaultColor,):DefaultButton(onPressed: (){
//                             if(monthsFormKey.currentState.validate()){
//
//                               double finalAmount = (amount-amount*(discountRate/100)).floor().toDouble();
//
//                               if(finalAmount == 0 && SubscriptionProvider().getUserSubscription().isFreeSubscriptionUsed){
//                                 showInSnackBar(context, "You already used one of our free subscription plan.", null,durationInSeconds: 2);
//                               }else if((balanceProvider.getBalance()!=null && balanceProvider.getBalance().amount >= finalAmount) || finalAmount == 0){
//
//                                 return showModal(
//                                   context: context,
//                                   builder: (context) => Dialog(
//                                     backgroundColor: Colors.transparent,
//                                     child: Container(
//                                       padding: EdgeInsets.all(20.0),
//                                       decoration: BoxDecoration(
//                                         color: themeProvider.themeColor().backgroundColor,
//                                         borderRadius: BorderRadius.circular(10),
//                                       ),
//                                       child: Column(
//                                         mainAxisSize: MainAxisSize.min,
//                                         crossAxisAlignment: CrossAxisAlignment.center,
//                                         children: [
//                                           Text("Do you want to renew ${widget.course.name} for $months months?\nPrice: $finalAmount ৳",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w500),),
//                                           SizedBox(
//                                             height: 25.0,
//                                           ),
//                                           Row(
//                                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                                             children: [
//                                               DefaultButton(
//                                                 onPressed: (){
//                                                   Navigator.of(context).pop();
//                                                 },
//                                                 buttonText: "Cancel",
//                                                 linearGradient: LinearGradient(
//                                                     begin: Alignment.topCenter,
//                                                     end: Alignment.bottomCenter,
//                                                     colors:  [
//                                                       Color(0xFFF15858),
//                                                       Color(0xFFAE2E2E),
//                                                     ]
//                                                 ),
//                                               ),
//                                               SizedBox(width: 20,),
//                                               DefaultButton(
//                                                 onPressed: () async{
//
//                                                   setState(() {
//                                                     isSubmit = true;
//                                                   });
//
//                                                   UserSubscriptionCourse course;
//
//                                                   if(isCurrentSubscriptionExpired){
//                                                     course = UserSubscriptionCourse(courseId:widget.course.id,name: widget.course.name,startAt: startAt,endAt: endAt);
//                                                   }else{
//                                                     course = UserSubscriptionCourse(courseId:widget.course.id,name: widget.course.name,startAt: userSubscriptionCourse.startAt,endAt: endAt);
//                                                   }
//                                                   Subscription subscription = Subscription(userId: CurrentUserProvider().getUser().uid,promoCode: promoCodeId,isRenew: true,amount: finalAmount,date: DateTime.now(),course: course,description: "From App");
//
//
//                                                   //Subscription
//                                                   bool value = await SubscriptionServices.makeSubscription(subscription);
//
//                                                   print(value);
//
//                                                   if(value){
//                                                     Navigator.of(context).pop();
//                                                     Navigator.of(context).pushReplacementNamed(ThankYouPage.routeName,arguments: "${widget.course.name} renewed for $months months.");
//                                                   }else{
//                                                     //Fluttertoast.showToast(msg: "Not renewed",gravity: ToastGravity.CENTER);
//                                                     showInSnackBar(context, "Not Renewed", null,durationInSeconds: 2);
//                                                     Navigator.of(context).pop();
//                                                   }
//
//                                                 },
//                                                 buttonText: "Yes",
//                                               ),
//
//                                             ],
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 );
//
//                               }else{
//                                 //Fluttertoast.showToast(msg: "Insufficient balance",gravity: ToastGravity.CENTER);
//                                 showInSnackBar(context, "Insufficient balance", null,durationInSeconds: 2);
//                               }
//                             }
//                           }, buttonText: "Renew")
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }