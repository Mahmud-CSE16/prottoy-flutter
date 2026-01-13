import 'package:animations/animations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_sslcommerz/model/SSLCTransactionInfoModel.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/course_subscription_card.dart';
import 'package:prottoy/common/components/subscription_plan_card.dart';
import 'package:prottoy/common/payment/bkash_payment_webview.dart';
import 'package:prottoy/common/payment/sslcommerz.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/services/payment_services.dart';
import 'package:prottoy/singleton/balance_singleton.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/models/subscription.dart';
import 'package:prottoy/models/subscription_plan.dart';
import 'package:prottoy/models/user_subscription.dart';
import 'package:prottoy/screens/Subscription/thank_you_page.dart';
import 'package:prottoy/screens/Payment/balance_page.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:provider/provider.dart';

class AppSubscriptionPaymentPage extends StatefulWidget {
  static const String routeName = "AppSubscriptionPaymentPage";

  final SubscriptionPlan subscriptionPlan;
  final Offer offer;

  AppSubscriptionPaymentPage({@required this.subscriptionPlan, this.offer});

  @override
  _AppSubscriptionPaymentPageState createState() => _AppSubscriptionPaymentPageState();
}

class _AppSubscriptionPaymentPageState extends State<AppSubscriptionPaymentPage> {
  ThemeProvider themeProvider;
  SubscriptionProvider subscriptionProvider;
  UserSubscriptionCourse userSubscriptionCourse;


  BalanceProvider balanceProvider;
  GlobalKey<FormState> monthsFormKey = GlobalKey<FormState>();
  TextEditingController monthsController = TextEditingController();
  GlobalKey<FormState> promoCodeFormKey = GlobalKey<FormState>();
  TextEditingController promoCodeController = TextEditingController();

  Widget promoCodeWidget;
  String promoCodeId;

  int months = 6;
  double amount = 0;
  double userDiscountRate=0;

  String selectedPackage = "6 Months"; //"Offer", "Monthly", "6 Months", "Yearly"

  DateTime startAt;
  DateTime endAt;

  bool isCurrentSubscriptionExpired=true;
  bool isPromoCodeApplied = false;
  bool isSubmit = false;

  String selectedPaymentMethod = "bKash"; //"SSLCommerz", "bKash", "AppWallet"

  @override
  void initState() {
    super.initState();

   WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
     setState(() {
       if(widget.offer == null){
         // monthsController.text =  months.toString();
         // amount = (widget.subscriptionPlan.app.discountPrice).floor().toDouble();
         amount = widget.subscriptionPlan.app.priceHalfYearly;
         monthsController.text =  months.toString();
       }else{
         selectedPackage = "Offer";
         months = widget.offer.months;
         monthsController.text =  months.toString();
         amount = (widget.offer.price).floor().toDouble();
       }
     });
   });
  }

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);
    subscriptionProvider = Provider.of<SubscriptionProvider>(context);

    balanceProvider = Provider.of<BalanceProvider>(context);


    //get current subscription
    if(widget.subscriptionPlan.app.id == "app"){
      userSubscriptionCourse = subscriptionProvider.getUserSubscription().app;
    }/*else if(widget.subscriptionPlan.app.id == "questionBank"){
      userSubscriptionCourse = subscriptionProvider.getUserSubscription().questionBank;
    }else{
      userSubscriptionCourse = subscriptionProvider.getUserSubscription().subjects[widget.subscriptionPlan.app.id];
    }*/

    //start time
    if(userSubscriptionCourse!=null && !userSubscriptionCourse.endAt.difference(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day)).isNegative){
      isCurrentSubscriptionExpired = false;
      startAt = userSubscriptionCourse.endAt.add(Duration(days: 1));
      endAt = DateTime(startAt.year,startAt.month+months,startAt.day);
    }else{
      isCurrentSubscriptionExpired = true;
      startAt = DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day);
      endAt = DateTime(DateTime.now().year,DateTime.now().month+months,DateTime.now().day);
    }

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
                      Text("Payment", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if(userSubscriptionCourse!=null) Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Current Subscription", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.75),fontSize: 18,fontWeight: FontWeight.w500),),
                        CoursesSubscriptionCard(course: userSubscriptionCourse, themeProvider: themeProvider,isButtonHide: true,),
                        SizedBox(height: 20,),
                        Text("Renew For", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.75), fontSize: 18, fontWeight: FontWeight.w500),),
                      ],
                    ),

                    SizedBox(height: 5,),
                    Container(
                      //padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                      // decoration: BoxDecoration(
                      //   color: themeProvider.themeColor().cardColor,
                      //   borderRadius: BorderRadius.circular(10),
                      //   boxShadow: themeProvider.themeColor().wideShadow,
                      // ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                if(widget.offer != null)InkWell(
                                  onTap: (){
                                    setState(() {
                                      months = widget.offer.months;
                                      amount = widget.offer.price;
                                      monthsController.text =  months.toString();
                                      selectedPackage = "Offer";
                                    });
                                  },
                                  child: SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: widget.offer.price, regularPricePerMonth: widget.subscriptionPlan.app.price, totalMonths: months, title: "Offer",isSelected:selectedPackage=="Offer")
                                ),
                                if(widget.offer != null)SizedBox(width: 10,),
                                // InkWell(
                                //   onTap: (){
                                //     setState(() {
                                //       months = 1;
                                //       amount = widget.subscriptionPlan.app.discountPrice;
                                //       monthsController.text =  months.toString();
                                //       selectedPackage = "Monthly";
                                //     });
                                //   },
                                //   child: SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: widget.subscriptionPlan.app.discountPrice, regularPricePerMonth: widget.subscriptionPlan.app.price, totalMonths: 1, title: "Monthly",isSelected:selectedPackage=="Monthly")),
                                // SizedBox(width: 10,),
                                InkWell(
                                  onTap: (){
                                    setState(() {
                                      months = 6;
                                      amount = widget.subscriptionPlan.app.priceHalfYearly;
                                      monthsController.text =  months.toString();
                                      selectedPackage = "6 Months";
                                    });
                                  },
                                  child: SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: widget.subscriptionPlan.app.priceHalfYearly, regularPricePerMonth: widget.subscriptionPlan.app.price, totalMonths: 6, title: "6 Months", isSelected:selectedPackage=="6 Months")
                                ),
                                SizedBox(width: 10,),
                                InkWell(
                                  onTap: (){
                                    setState(() {
                                      months = 12;
                                      amount = widget.subscriptionPlan.app.priceYearly;
                                      monthsController.text =  months.toString();
                                      selectedPackage = "Yearly";
                                    });
                                  },
                                  child: SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: widget.subscriptionPlan.app.priceYearly, regularPricePerMonth: widget.subscriptionPlan.app.price, totalMonths: 12, title: "Yearly",isSelected:selectedPackage=="Yearly")
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10,),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text(widget.subscriptionPlan.app.name,style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600),)),
                              Column(
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text("${(amount).floor()} ৳", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 20, fontWeight: FontWeight.w500),),
                                      Text(" -${(100-(amount/(widget.subscriptionPlan.app.price*months))*100).round()}%", style: TextStyle(color: AppColor.green,fontSize: 13,fontWeight: FontWeight.w600),),
                                    ],
                                  ),
                                  Text(" ${(widget.subscriptionPlan.app.price*months).floor()} ",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.5),fontSize: 15,decoration: TextDecoration.lineThrough,fontWeight: FontWeight.w500),),
                                ],
                              )
                            ],
                          ),
                          Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(CupertinoIcons.calendar_badge_plus,size: 17,),
                                  SizedBox(width: 5,),
                                  Text("Start: ${DateFormat("dd MMM, yyyy").format(startAt)}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 13, fontWeight: FontWeight.w500),),
                                ],
                              ),
                              SizedBox(width: 10,),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(CupertinoIcons.calendar_badge_minus,size: 17,),
                                  SizedBox(width: 5,),
                                  Text("End: ${DateFormat("dd MMM, yyyy").format(endAt)}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color:themeProvider.themeColor().textColor,fontSize: 13, fontWeight: FontWeight.w500),)
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 20,),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Renew period (months) : ", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color:themeProvider.themeColor().textColor,fontSize: 13, fontWeight: FontWeight.w500),),
                               (selectedPackage != "Monthly") ? Text(months.toString(), style: TextStyle(color:themeProvider.themeColor().textColor,fontSize: 16, fontWeight: FontWeight.w600)) : Expanded(
                                child: Form(
                                  key: monthsFormKey,
                                  child: CustomTextFormField(
                                    controller: monthsController,
                                    themeProvider: themeProvider,
                                    enabled: true,
                                    validator: (value){
                                      int months = int.tryParse(value)??0;

                                      if(months==0){
                                        return "Please enter 1 to 24";
                                      }else if( amount !=0 && (months<1 || months>12)){
                                        return "Please enter 1 to 24";
                                      }else if(amount == 0 && months>1){

                                        // WidgetsBinding.instance.addPostFrameCallback((_){
                                        //   monthsController.text = 1.toString();
                                        // });
                                        return "Free subscription for 1 month";

                                      }
                                      return null;
                                    },
                                    labelAndHintText: 'Months',
                                    keyboardType:TextInputType.number,
                                    prefixIcon: null,
                                    onChanged: (value){
                                      setState(() {

                                        if((int.tryParse(value)??0)>0){
                                          months = int.parse(value);
                                          amount = (widget.subscriptionPlan.app.discountPrice.floor()*months).toDouble();
                                          endAt = DateTime(DateTime.now().year,DateTime.now().month+months,DateTime.now().day);
                                        }
                                      });
                                    }
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Divider(thickness: 2,height: 30,),
                          StreamBuilder(
                              stream: SubscriptionServices.getUserDiscountRate(),
                              builder: (context,snapshot){

                                if(snapshot.data != null) {
                                  //print(snapshot.data.data()["Campus Ambassador"]);

                                  if(snapshot.data.data()[CurrentUserProvider().getUser().userType]!=null){

                                    WidgetsBinding.instance.addPostFrameCallback((_){

                                      setState(() {
                                        userDiscountRate = snapshot.data.data()[CurrentUserProvider().getUser().userType]*1.0;
                                        promoCodeId = CurrentUserProvider().getUser().userType;
                                      });

                                    });


                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
                                            children: [
                                              TextSpan(
                                                text: "You are one of our "
                                              ),
                                              TextSpan(
                                                  text: "${CurrentUserProvider().getUser().userType}",style: TextStyle(fontSize: 16,color: AppColor.green,fontWeight: FontWeight.w500),
                                              ),
                                              TextSpan(
                                                  text: ". So, you will get "
                                              ),
                                              TextSpan(
                                                  text: "${snapshot.data.data()[CurrentUserProvider().getUser().userType]}%", style: TextStyle(fontSize: 17,color: AppColor.green,fontWeight: FontWeight.w500),
                                              ),
                                              TextSpan(
                                                  text: " discount."
                                              ),
                                            ]
                                          ),
                                        ),
                                        Divider(thickness: 2,height: 30,),
                                      ],
                                    );
                                  }else{
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Form(
                                                key: promoCodeFormKey,
                                                child: CustomTextFormField(
                                                    controller: promoCodeController,
                                                    themeProvider: themeProvider,
                                                    enabled: true,
                                                    validator: (value){
                                                      // if(value.isEmpty){
                                                      //   return "Field can't be empty";
                                                      // }
                                                      return null;
                                                    },
                                                    labelAndHintText: 'Promo Code',
                                                    keyboardType:TextInputType.text,
                                                    prefixIcon: null,
                                                    onChanged: (value){}
                                                ),
                                              ),
                                            ),
                                            isPromoCodeApplied? SpinKitCircle(color: themeProvider.themeColor().defaultColor,)

                                            : DefaultButton(onPressed: () async{

                                              if(promoCodeController.text.isNotEmpty) {

                                                WidgetsBinding.instance
                                                    .addPostFrameCallback((_) {
                                                  setState(() {
                                                    isPromoCodeApplied = true;
                                                  });
                                                });

                                                await SubscriptionServices.getPromoCode(promoCodeController.text).then((promoCode){

                                                  if(promoCode != null){
                                                    if(promoCode.expiryDate.compareTo(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day))<0){
                                                      setState(() {
                                                        //discount rate
                                                        userDiscountRate = 0;
                                                        promoCodeId = "";

                                                        promoCodeWidget =  RichText(
                                                          text: TextSpan(
                                                              style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
                                                              children: [
                                                                TextSpan(
                                                                    text: "This promo code is "
                                                                ),
                                                                TextSpan(
                                                                  text: "Expired",style: TextStyle(color: AppColor.red,fontWeight: FontWeight.w500),
                                                                ),
                                                                TextSpan(
                                                                    text: "."
                                                                ),
                                                              ]
                                                          ),
                                                        );
                                                      });
                                                    }else{
                                                      setState(() {
                                                        //discount rate
                                                        userDiscountRate = promoCode.discountRate;
                                                        promoCodeId = promoCode.id;

                                                        promoCodeWidget =  RichText(
                                                          text: TextSpan(
                                                              style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
                                                              children: [
                                                                TextSpan(
                                                                  text: "${promoCode.discountRate.floor()}%",style: TextStyle(fontSize: 19,color: AppColor.green,fontWeight: FontWeight.w500),
                                                                ),
                                                                TextSpan(
                                                                    text: " discount applied by the promo code."
                                                                ),
                                                              ]
                                                          ),
                                                        );
                                                      });
                                                    }
                                                  }else{
                                                   setState(() {
                                                     //discount rate
                                                     userDiscountRate = 0;
                                                     promoCodeId = "";

                                                     promoCodeWidget =  RichText(
                                                       text: TextSpan(
                                                           style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
                                                           children: [
                                                             TextSpan(
                                                                 text: "This promo code is "
                                                             ),
                                                             TextSpan(
                                                               text: "Invalid",style: TextStyle(color: AppColor.red,fontWeight: FontWeight.w500),
                                                             ),
                                                             TextSpan(
                                                                 text: "."
                                                             ),
                                                           ]
                                                       ),
                                                     );
                                                   });
                                                  }
                                                });

                                                WidgetsBinding.instance
                                                    .addPostFrameCallback((_) {
                                                  setState(() {
                                                    isPromoCodeApplied = false;
                                                  });
                                                });


                                              }

                                            }, buttonText: "Apply"),
                                          ],
                                        ),
                                        if(promoCodeWidget != null) Padding(
                                          padding: const EdgeInsets.only(top: 8),
                                          child: promoCodeWidget,
                                        ),
                                        Divider(thickness: 2,height: 30,),
                                      ],
                                    );
                                  }
                                }

                                return SizedBox();
                              },
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Total Price: ", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 14, fontWeight: FontWeight.w400),),
                              Text("${(amount-amount*(userDiscountRate/100)).floor()} ৳", style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
                            ],
                          ),
                          SizedBox(height: 15,),
                          InkWell(
                            onTap: (){
                              setState(() {
                                selectedPaymentMethod = "bKash";
                              });
                            },
                            child: Container(
                                height: 80,
                                margin: EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: selectedPaymentMethod == "bKash"? themeProvider.themeColor().defaultColor : themeProvider.themeColor().defaultColor.withOpacity(.3),width: 1.5)
                                ),
                                child: Stack(
                                  children: [
                                    Center(child: Image.asset(AppImage.getPath('bkash'))),
                                    if(selectedPaymentMethod == "bKash")Positioned(
                                        top: 0,
                                        right: 0,
                                        child: Icon(Icons.check_circle, color: themeProvider.themeColor().defaultColor,size: 25,)
                                    ),
                                  ],
                                )
                            ),
                          ),
                          InkWell(
                            onTap: (){
                              setState(() {
                                selectedPaymentMethod = "SSLCommerz";
                              });
                            },
                            child: Container(
                                height: 80,
                                margin: EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: selectedPaymentMethod == "SSLCommerz"? themeProvider.themeColor().defaultColor : themeProvider.themeColor().defaultColor.withOpacity(.3),width: 1.5)
                                ),
                                child: Stack(
                                  children: [
                                    Center(child: Padding(
                                      padding: const EdgeInsets.all(10.0),
                                      child: Image.asset(AppImage.getPath('sslcommerz')),
                                    )),
                                    if(selectedPaymentMethod == "SSLCommerz")Positioned(
                                        top: 0,
                                        right: 0,
                                        child: Icon(Icons.check_circle, color: themeProvider.themeColor().defaultColor,size: 25,)
                                    ),
                                  ],
                                )
                            ),
                          ),
                          InkWell(
                            onTap: (){
                              setState(() {
                                selectedPaymentMethod = "AppWallet";
                              });
                            },
                            child: Container(
                                height: 80,
                                margin: EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: selectedPaymentMethod == "AppWallet"? themeProvider.themeColor().defaultColor : themeProvider.themeColor().defaultColor.withOpacity(.3),width: 1.5)
                                ),
                                child: Stack(
                                  children: [
                                    Center(child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SvgPicture.asset(DrawerSvg.getPath("purse"),height: 27,),
                                            SizedBox(width: 10,),
                                            Text("App Wallet", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 16, fontWeight: FontWeight.w500),),
                                          ],
                                        ),
                                        if(selectedPaymentMethod == "AppWallet")if(balanceProvider.getBalance()==null || (balanceProvider.getBalance().amount<=(amount-amount*(userDiscountRate/100)).floor())) Column(
                                          children: [
                                            SizedBox(height: 5,),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  "Insufficient balance",
                                                  style: TextStyle(color: Colors.red,fontSize: 12,fontWeight: FontWeight.w500),
                                                ),
                                                SizedBox(width: 10,),
                                                InkWell(
                                                  onTap: (){
                                                    Navigator.of(context).pushNamed(BalancePage.routeName);
                                                  },
                                                  child: Container(
                                                      padding: EdgeInsets.symmetric(horizontal: 15,vertical: 3),
                                                      decoration: BoxDecoration(
                                                          gradient: AppGradient.getColorGradient('red'),
                                                          borderRadius: BorderRadius.circular(25)
                                                      ),
                                                      child: Text("Add Balance", style: TextStyle(color: Colors.white,fontSize: 12,fontWeight: FontWeight.w500),)),
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    )),
                                    if(selectedPaymentMethod == "AppWallet")Positioned(
                                        top: 0,
                                        right: 0,
                                        child: Icon(Icons.check_circle, color: themeProvider.themeColor().defaultColor,size: 25,)
                                    ),
                                  ],
                                )
                            ),
                          ),
                          SizedBox(height: 15,),
                          isSubmit?SpinKitCircle(color: themeProvider.themeColor().defaultColor,):DefaultButton(onPressed: () async{
                            if(months>0){

                              double finalAmount = (amount-amount*(userDiscountRate/100)).floor().toDouble();

                              UserSubscriptionCourse course;

                              if(isCurrentSubscriptionExpired){
                                course = UserSubscriptionCourse(courseId:widget.subscriptionPlan.app.id,name: widget.subscriptionPlan.app.name,startAt: startAt,endAt: endAt);
                              }else{
                                course = UserSubscriptionCourse(courseId:widget.subscriptionPlan.app.id,name: widget.subscriptionPlan.app.name,startAt: userSubscriptionCourse.startAt,endAt: endAt);
                              }

                              Subscription subscription = Subscription(userId: CurrentUserProvider().getUser().uid,promoCode: promoCodeId,isRenew: userSubscriptionCourse!=null,amount: finalAmount,date: DateTime.now(),course: course,paymentMethod: selectedPaymentMethod,description: "From App");

                              if(finalAmount == 0 && SubscriptionProvider().getUserSubscription().isFreeSubscriptionUsed){
                                showInSnackBar(context, "You already used one of our free subscription plan.", null,durationInSeconds: 2);
                              }else if( selectedPaymentMethod == "AppWallet"){

                                if((balanceProvider.getBalance()!=null && balanceProvider.getBalance().amount >= finalAmount)  || finalAmount == 0 ){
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
                                            Text("Do you want to purchase ${widget.subscriptionPlan.app.name} for $months months?\nPrice: $finalAmount ৳",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w500),),
                                            SizedBox(
                                              height: 25.0,
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                                              children: [
                                                DefaultButton(
                                                  onPressed: (){
                                                    Navigator.of(context).pop();
                                                  },
                                                  buttonText: "Cancel",
                                                  linearGradient: LinearGradient(
                                                      begin: Alignment.topCenter,
                                                      end: Alignment.bottomCenter,
                                                      colors:  [
                                                        Color(0xFFF15858),
                                                        Color(0xFFAE2E2E),
                                                      ]
                                                  ),
                                                ),
                                                SizedBox(width: 20,),
                                                DefaultButton(
                                                  onPressed: () async{

                                                    setState(() {
                                                      isSubmit = true;
                                                    });

                                                    //Subscription
                                                    bool value = await SubscriptionServices.makeSubscription(subscription);

                                                    print(value);

                                                    if(value){
                                                      Navigator.of(context).pop();

                                                      if(selectedPackage == "Offer" && widget.offer!=null && widget.offer.id!=null){
                                                        SubscriptionServices.addOfferSubscriber(widget.offer.id);
                                                      }

                                                      Navigator.of(context).pushReplacementNamed(ThankYouPage.routeName,arguments: "${widget.subscriptionPlan.app.name} purchased for $months months.");
                                                    }else{
                                                      //Fluttertoast.showToast(msg: "Not renewed",gravity: ToastGravity.CENTER);
                                                      showInSnackBar(context, "Not Purchased!", null,durationInSeconds: 2);
                                                      Navigator.of(context).pop();
                                                    }

                                                  },
                                                  buttonText: "Yes",
                                                ),

                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }else{
                                  //Fluttertoast.showToast(msg: "Insufficient balance",gravity: ToastGravity.CENTER);
                                  showInSnackBar(context, "Insufficient balance", null,durationInSeconds: 2);
                                }
                              }else if(selectedPaymentMethod == "SSLCommerz"){
                                print("SSLCommerz Payment");

                                //Make Payment
                                SSLCTransactionInfoModel sslcTransaction = await SSLCommerzPayment.sslCommerzSubscriptionPayment(subscription);

                                if(sslcTransaction != null && sslcTransaction.tranId != null){

                                  subscription.transactionId = sslcTransaction.tranId;

                                  setState(() {
                                    isSubmit = true;
                                  });

                                  //Make Subscription
                                  bool value = await SubscriptionServices.makeSubscription(subscription);
                                  print(value);

                                  if(value){
                                    if(selectedPackage == "Offer" && widget.offer!=null && widget.offer.id!=null){
                                      SubscriptionServices.addOfferSubscriber(widget.offer.id);
                                    }
                                    Navigator.of(context).pushReplacementNamed(ThankYouPage.routeName,arguments: "${widget.subscriptionPlan.app.name} purchased for $months months.");
                                  }else{
                                    //Fluttertoast.showToast(msg: "Not renewed",gravity: ToastGravity.CENTER);
                                    showInSnackBar(context, "Not Purchased!", null,durationInSeconds: 2);
                                  }

                                }else{
                                  showInSnackBar(context, "Transaction Failed!", null);
                                }

                              }else if(selectedPaymentMethod == "bKash"){
                                print("bKash Payment");
                                String returnUrl = await Navigator.of(context).push(MaterialPageRoute(builder: (context)=>BkashPaymentWebView(amount: subscription.amount.floor(),courseId: subscription.course.courseId,courseName: subscription.course.name,categoryId: "app",phoneNumber: CurrentUserProvider().getUser().phone.substring(CurrentUserProvider().getUser().phone.length-11),) ));
                                if(returnUrl != null && returnUrl.isNotEmpty){
                                  print(returnUrl);

                                  var paymentID = Uri.parse(returnUrl).queryParameters['paymentID'];
                                  var merchantInvoiceNumber = Uri.parse(returnUrl).queryParameters['merchantInvoiceNumber'];
                                  var statusCode = Uri.parse(returnUrl).queryParameters['statusCode'];
                                  var statusMessage = Uri.parse(returnUrl).queryParameters['statusMessage'];


                                  setState(() {
                                    isSubmit = true;
                                  });

                                  PaymentServices.getInvoice(merchantInvoiceNumber).then((value)async{
                                    if(value.data != null){
                                      if(value.data.transactionStatus == "Completed"){
                                        subscription.transactionId = paymentID;
                                        subscription.invoiceId = merchantInvoiceNumber;

                                        //Make Subscription
                                        bool value = await SubscriptionServices.makeSubscription(subscription);
                                        print(value);

                                        WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                                          setState(() {
                                            isSubmit = false;
                                          });
                                        });

                                        if(value){
                                          if(selectedPackage == "Offer" && widget.offer!=null && widget.offer.id!=null){
                                            SubscriptionServices.addOfferSubscriber(widget.offer.id);
                                          }
                                          Navigator.of(context).pushReplacementNamed(ThankYouPage.routeName,arguments: "${widget.subscriptionPlan.app.name} purchased for $months months.");
                                        }else{
                                          //Fluttertoast.showToast(msg: "Not renewed",gravity: ToastGravity.CENTER);
                                          showInSnackBar(context, "Not Purchased!", null,durationInSeconds: 2);
                                        }
                                      }else{
                                        setState(() {
                                          isSubmit = false;
                                        });
                                        showInSnackBar(context,value.data.statusMessage??"Payment Failed",null,durationInSeconds: 5);
                                      }
                                    }else{
                                      setState(() {
                                        isSubmit = false;
                                      });
                                      showInSnackBar(context,value.errorMessage??"Payment Failed",null,durationInSeconds: 5);
                                    }
                                  });
                                  /*if(statusCode == "0000"){
                                    subscription.transactionId = paymentID;
                                    subscription.invoiceId = merchantInvoiceNumber;

                                    setState(() {
                                      isSubmit = true;
                                    });

                                    //Make Subscription
                                    bool value = await SubscriptionServices.makeSubscription(subscription);
                                    print(value);

                                    if(value){
                                      if(selectedPackage == "Offer" && widget.offer!=null && widget.offer.id!=null){
                                        SubscriptionServices.addOfferSubscriber(widget.offer.id);
                                      }
                                      Navigator.of(context).pushReplacementNamed(ThankYouPage.routeName,arguments: "${widget.subscriptionPlan.app.name} purchased for $months months.");
                                    }else{
                                      //Fluttertoast.showToast(msg: "Not renewed",gravity: ToastGravity.CENTER);
                                      showInSnackBar(context, "Not Purchased!", null,durationInSeconds: 2);
                                    }

                                  }else{
                                    showInSnackBar(context,statusMessage??"Payment Failed",null,durationInSeconds: 5);
                                  }*/
                                }else{

                                }
                              }
                            }
                          }, buttonText: userSubscriptionCourse != null? "Renew" : "Purchase"),
                          SizedBox(height: 25,),
                        ],
                      ),
                    ),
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