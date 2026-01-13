import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/subscription_plan_card.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/subscription_plan.dart';
import 'package:prottoy/screens/Subscription/payment/app_subscription_payment_page.dart';
import 'package:prottoy/screens/Subscription/renew_page.dart';
import 'package:provider/provider.dart';

import '../subscribe_page.dart';

class AppSubscriptionPlanWidget extends StatefulWidget {

  const AppSubscriptionPlanWidget({
    Key key,
    @required this.subscriptionPlan,
    @required this.isAlreadySubscribed,
  }) : super(key: key);

  final SubscriptionPlan subscriptionPlan;
  final bool isAlreadySubscribed;

  @override
  _AppSubscriptionPlanWidgetState createState() => _AppSubscriptionPlanWidgetState();
}

class _AppSubscriptionPlanWidgetState extends State<AppSubscriptionPlanWidget> with  AutomaticKeepAliveClientMixin{

  int pageIndex = 1;

  PageController _pageController;

  ThemeProvider themeProvider;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void initState() {
    super.initState();

    _pageController = PageController(initialPage: pageIndex);
  }



  @override
  Widget build(BuildContext context) {
    super.build(context);
    themeProvider = Provider.of<ThemeProvider>(context);

    return Container(
      margin: EdgeInsets.only(left: 15,right: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Padding(
          //   padding: const EdgeInsets.symmetric(vertical:5.0,horizontal: 15),
          //   child: Row(
          //     children: [
          //       Expanded(
          //         child: InkWell(
          //           onTap: (){
          //             _pageController.animateToPage(0, duration: Duration(milliseconds: 100), curve: Curves.easeIn);
          //           },
          //           child: AnimatedContainer(
          //             duration: Duration(milliseconds: 500),
          //             padding: EdgeInsets.symmetric(vertical: 7,horizontal: 10),
          //             decoration: BoxDecoration(
          //                 color: pageIndex == 0? Colors.grey:Colors.grey.withOpacity(.4),
          //                 gradient: AppGradient.getColorGradient("default"),
          //                 borderRadius: BorderRadius.circular(20)
          //             ),
          //             child: Center(child: Text("Free", style: TextStyle(color:pageIndex == 0? Colors.white: themeProvider.themeColor().textColor, fontSize: 14, fontWeight: FontWeight.w600),)),
          //           ),
          //         ),
          //       ),
          //       SizedBox(width: 10,),
          //       Expanded(
          //         child: InkWell(
          //           onTap: (){
          //             _pageController.animateToPage(1, duration: Duration(milliseconds: 100), curve: Curves.easeIn);
          //           },
          //           child: AnimatedContainer(
          //             duration: Duration(milliseconds: 500),
          //             padding: EdgeInsets.symmetric(vertical: 7,horizontal: 10),
          //             decoration: BoxDecoration(
          //                 color: pageIndex == 1? Colors.grey:Colors.grey.withOpacity(.4),
          //                 gradient: AppGradient.getColorGradient("default"),
          //                 borderRadius: BorderRadius.circular(20)
          //             ),
          //             child: Center(child: Text("Premium", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color:pageIndex == 1? Colors.white: themeProvider.themeColor().textColor, fontSize: 14, fontWeight: FontWeight.w600),)),
          //           ),
          //         ),
          //       )
          //     ],
          //   ),
          // ),
          SizedBox(height: 5,),
          InkWell(
            onTap: (){
              isInternetConnected().then((value){
                if(value){
                  // if(widget.isAlreadySubscribed){
                  //   Navigator.of(context).pushNamed(RenewPage.routeName, arguments: widget.subscriptionPlan.app);
                  // }else {
                  //   Navigator.of(context).pushNamed(SubscribePage.routeName, arguments: widget.subscriptionPlan.app);
                  // }

                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => AppSubscriptionPaymentPage(subscriptionPlan:widget.subscriptionPlan)));

                }else{
                  showInSnackBar(context, "No Internet Connected", (){});
                }
              });
            },
            child: Stack(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 12),
                  margin: EdgeInsets.only(top: 50),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: themeProvider.themeColor().defaultColor,width: .5)
                  ),

                  child: Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: 30,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: List<Widget>.from(widget.subscriptionPlan.benefits.map((benefit)=> SubscriptionServiceItem(themeProvider: themeProvider,benefit: benefit,isPremium: true,)).toList()),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          // SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: widget.subscriptionPlan.app.discountPrice, regularPricePerMonth: widget.subscriptionPlan.app.price, totalMonths: 1, title: "Monthly"),
                          SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: widget.subscriptionPlan.app.priceHalfYearly, regularPricePerMonth: widget.subscriptionPlan.app.price, totalMonths: 6, title: "6 Months"),
                          SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: widget.subscriptionPlan.app.priceYearly, regularPricePerMonth: widget.subscriptionPlan.app.price, totalMonths: 12, title: "Yearly"),
                        ],
                      ),
                      DefaultCircleButton(buttonText: "HSC 1st Year ${widget.isAlreadySubscribed? "Renew" :"Purchase Now"}", onPressed: null,)

                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    height: 75,
                    width: 75,
                    padding: EdgeInsets.all(8),
                    margin: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: themeProvider.themeColor().cardColor,
                      shape: BoxShape.circle,
                      boxShadow: themeProvider.themeColor().wideShadow,
                      //gradient: AppGradient.getColorGradient(course.name),
                    ),
                    child: FittedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Full Course", style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 12, fontWeight: FontWeight.w600),),
                          // Row(
                          //   mainAxisSize: MainAxisSize.min,
                          //   crossAxisAlignment: CrossAxisAlignment.end,
                          //   children: [
                          //     Text("${(widget.subscriptionPlan.app.priceHalfYearly).floor()}৳", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 23, fontWeight: FontWeight.w600),),
                          //     // Text("${(widget.subscriptionPlan.app.discountPrice).floor()}৳", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 23, fontWeight: FontWeight.w500),),
                          //     // Text("-${(100-(widget.subscriptionPlan.app.discountPrice/(widget.subscriptionPlan.app.price*1))*100).round()}%", style: TextStyle(color: AppColor.green,fontSize: 14,fontWeight: FontWeight.w600),),
                          //   ],
                          // ),
                          // Text("${(widget.subscriptionPlan.app.price).floor()}",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.5),fontSize: 15,decoration: TextDecoration.lineThrough,fontWeight: FontWeight.w500),),
                          Text("${(widget.subscriptionPlan.app.priceHalfYearly).floor()}৳", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 23, fontWeight: FontWeight.w600,height: 1.1),textHeightBehavior: TextHeightBehavior(applyHeightToLastDescent: true),),
                          Text("6 months", style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 11, fontWeight: FontWeight.w700,height: .7),),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
          // Expanded(
          //     child: PageView(
          //       //physics: NeverScrollableScrollPhysics(),
          //       controller: _pageController,
          //       onPageChanged: (value){
          //         setState(() {
          //           pageIndex = value;
          //         });
          //       },
          //       children: [
          //         //Free
          //         Stack(
          //           children: [
          //             Container(
          //               padding: EdgeInsets.symmetric(horizontal: 15,vertical: 12),
          //               margin: EdgeInsets.only(left: 15,right: 15,top: 50),
          //               height: double.infinity,
          //               decoration: BoxDecoration(
          //                 borderRadius: BorderRadius.circular(10),
          //                 border: Border.all(color: themeProvider.themeColor().defaultColor,width: .5)
          //               ),
          //
          //               child: SingleChildScrollView(
          //                 child: Column(
          //                   crossAxisAlignment: CrossAxisAlignment.stretch,
          //                   children: [
          //                     SizedBox(height: 30,),
          //                     Column(
          //                       crossAxisAlignment: CrossAxisAlignment.stretch,
          //                       children: List<Widget>.from(widget.subscriptionPlan.benefits.map((benefit)=> SubscriptionServiceItem(themeProvider: themeProvider,benefit: benefit,isPremium: false,)).toList()),
          //                     ),
          //                   ],
          //                 ),
          //               ),
          //             ),
          //             Align(
          //               alignment: Alignment.topCenter,
          //               child: Container(
          //                 height: 75,
          //                 width: 75,
          //                 padding: EdgeInsets.all(8),
          //                 margin: EdgeInsets.all(10),
          //                 alignment: Alignment.center,
          //                 decoration: BoxDecoration(
          //                   color: themeProvider.themeColor().cardColor,
          //                   shape: BoxShape.circle,
          //                   boxShadow: themeProvider.themeColor().wideShadow,
          //                   //gradient: AppGradient.getColorGradient(course.name),
          //                 ),
          //                 child: Text("Free", textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 17, fontWeight: FontWeight.w500)),
          //               ),
          //             ),
          //           ],
          //         ),
          //
          //         //Premium
          //         Stack(
          //           children: [
          //             InkWell(
          //               onTap: (){
          //                 isInternetConnected().then((value){
          //                   if(value){
          //                     // if(widget.isAlreadySubscribed){
          //                     //   Navigator.of(context).pushNamed(RenewPage.routeName, arguments: widget.subscriptionPlan.app);
          //                     // }else {
          //                     //   Navigator.of(context).pushNamed(SubscribePage.routeName, arguments: widget.subscriptionPlan.app);
          //                     // }
          //
          //                     Navigator.of(context).push(MaterialPageRoute(builder: (context) => AppSubscriptionPaymentPage(subscriptionPlan:widget.subscriptionPlan)));
          //
          //                   }else{
          //                     showInSnackBar(context, "No Internet Connected", (){});
          //                   }
          //                 });
          //               },
          //               child: Container(
          //                 padding: EdgeInsets.symmetric(horizontal: 15,vertical: 12),
          //                 margin: EdgeInsets.only(left: 15,right: 15,top: 50),
          //                 decoration: BoxDecoration(
          //                     borderRadius: BorderRadius.circular(10),
          //                     border: Border.all(color: themeProvider.themeColor().defaultColor,width: .5)
          //                 ),
          //
          //                 child: Column(
          //                   children: [
          //                     Expanded(
          //                       child: SingleChildScrollView(
          //                         child: Column(
          //                           crossAxisAlignment: CrossAxisAlignment.stretch,
          //                           children: [
          //                             SizedBox(height: 30,),
          //                             Column(
          //                               crossAxisAlignment: CrossAxisAlignment.stretch,
          //                               children: List<Widget>.from(widget.subscriptionPlan.benefits.map((benefit)=> SubscriptionServiceItem(themeProvider: themeProvider,benefit: benefit,isPremium: true,)).toList()),
          //                             ),
          //                           ],
          //                         ),
          //                       ),
          //                     ),
          //                     Row(
          //                       mainAxisAlignment: MainAxisAlignment.spaceAround,
          //                       children: [
          //                         // SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: widget.subscriptionPlan.app.discountPrice, regularPricePerMonth: widget.subscriptionPlan.app.price, totalMonths: 1, title: "Monthly"),
          //                         SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: widget.subscriptionPlan.app.priceHalfYearly, regularPricePerMonth: widget.subscriptionPlan.app.price, totalMonths: 6, title: "6 Months"),
          //                         SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: widget.subscriptionPlan.app.priceYearly, regularPricePerMonth: widget.subscriptionPlan.app.price, totalMonths: 12, title: "Yearly"),
          //                       ],
          //                     ),
          //                     DefaultCircleButton(buttonText: "Full App ${widget.isAlreadySubscribed? "Renew" :"Purchase Now"}", onPressed: null,)
          //
          //                   ],
          //                 ),
          //               ),
          //             ),
          //             Align(
          //               alignment: Alignment.topCenter,
          //               child: Container(
          //                 height: 75,
          //                 width: 75,
          //                 padding: EdgeInsets.all(8),
          //                 margin: EdgeInsets.all(10),
          //                 decoration: BoxDecoration(
          //                   color: themeProvider.themeColor().cardColor,
          //                   shape: BoxShape.circle,
          //                   boxShadow: themeProvider.themeColor().wideShadow,
          //                   //gradient: AppGradient.getColorGradient(course.name),
          //                 ),
          //                 child: FittedBox(
          //                   child: Column(
          //                     crossAxisAlignment: CrossAxisAlignment.center,
          //                     mainAxisAlignment: MainAxisAlignment.center,
          //                     children: [
          //                       Text("Price", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7),fontSize: 15, fontWeight: FontWeight.w500),),
          //                       Row(
          //                         mainAxisSize: MainAxisSize.min,
          //                         crossAxisAlignment: CrossAxisAlignment.end,
          //                         children: [
          //                           Text("${(widget.subscriptionPlan.app.priceHalfYearly).floor()}৳", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 23, fontWeight: FontWeight.w500),),
          //                           // Text("${(widget.subscriptionPlan.app.discountPrice).floor()}৳", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 23, fontWeight: FontWeight.w500),),
          //                           // Text("-${(100-(widget.subscriptionPlan.app.discountPrice/(widget.subscriptionPlan.app.price*1))*100).round()}%", style: TextStyle(color: AppColor.green,fontSize: 14,fontWeight: FontWeight.w600),),
          //                         ],
          //                       ),
          //                       // Text("${(widget.subscriptionPlan.app.price).floor()}",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.5),fontSize: 15,decoration: TextDecoration.lineThrough,fontWeight: FontWeight.w500),),
          //                     ],
          //                   ),
          //                 ),
          //               ),
          //             ),
          //           ],
          //         ),
          //       ],
          //     )
          // )
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class SubscriptionServiceItem extends StatelessWidget {
  const SubscriptionServiceItem({
    Key key,
    @required this.themeProvider,
    @required this.benefit,
    @required this.isPremium,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final Benefit benefit;
  final bool isPremium;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          (!benefit.isPremium || isPremium) ? ShaderMask(
            shaderCallback: (bounds) => AppGradient.getColorGradient("default").createShader(bounds),
            child: Icon(CupertinoIcons.check_mark_circled_solid,size: 23,color: Colors.white,)
          ) : ShaderMask(
            shaderCallback: (bounds) => AppGradient.getColorGradient("red").createShader(bounds),
            child: Icon(CupertinoIcons.xmark_circle_fill,size: 23,color: Colors.white,)
          ),
          SizedBox(width: 5,),
          Expanded(child: Padding(
            padding: const EdgeInsets.only(top: 2.0),
            child: Text(benefit.text,style: TextStyle(fontFamily: "NotoSans",letterSpacing: 0,fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
          )),
        ],
      ),
    );
  }
}
