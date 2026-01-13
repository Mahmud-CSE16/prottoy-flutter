import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:marquee_widget/marquee_widget.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/default_button.dart';
import 'package:prottoy/common/components/video_card_shimmer.dart';
import 'package:prottoy/common/config/configs.dart';
import 'package:prottoy/common/dialogs/subscription_dialog.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/common/utilities.dart';
import 'package:prottoy/models/course_subscription.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/subscription_plan.dart';
import 'package:prottoy/screens/Subscription/payment/app_subscription_payment_page.dart';
import 'package:prottoy/screens/Subscription/payment/course_subscription_payment_page.dart';
import 'package:prottoy/screens/Subscription/renew_page.dart';
import 'package:prottoy/screens/Subscription/subscribe_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/course_details_page.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';

// class SubscriptionPlanCard extends StatelessWidget {
//   const SubscriptionPlanCard({
//     Key key,
//     @required this.course,
//     @required this.themeProvider,
//     @required this.isAlreadySubscribed,
//   }) : super(key: key);
//
//   final SubscriptionPlanCourse course;
//   final ThemeProvider themeProvider;
//   final bool isAlreadySubscribed;
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: (){
//
//         isInternetConnected().then((value){
//           if(value){
//             if(isAlreadySubscribed){
//               Navigator.of(context).pushNamed(RenewPage.routeName, arguments: course);
//             }else {
//               Navigator.of(context).pushNamed(SubscribePage.routeName, arguments: course);
//             }
//           }else{
//             showInSnackBar(context, "No Internet Connected", (){});
//           }
//         });
//       },
//       child: Container(
//         height: 135,
//         padding: EdgeInsets.symmetric(vertical: 10),
//         width: SizeConfig.screenWidth,
//         child: Stack(
//           children: [
//             Positioned(
//               bottom: 0,
//               left: 0,
//               right: 0,
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
//                 margin: EdgeInsets.only(top: 40,),
//                 decoration: BoxDecoration(
//                   color: Colors.black.withOpacity(.7),
//                   gradient: AppGradientTransparent.getColorGradient(course.name),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Row(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal:3.0),
//                       child: Image.asset(SubjectIcon.getPath(course.name),width: 50, height: 50,),
//                     ),
//                     Expanded(child: Align(alignment: Alignment.centerLeft,child: Text(course.name, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18, fontWeight: FontWeight.w500),))),
//                     isAlreadySubscribed ?
//                         SizedBox(
//                           height: 30,
//                           child: DefaultButton(onPressed: null, buttonText: "Renew",linearGradient: AppGradientTransparent.getColorGradient(course.name),),
//                         )
//                         : SizedBox(
//                           height: 30,
//                           child: DefaultButton(onPressed: null, buttonText: "Purchase Now",linearGradient: AppGradientTransparent.getColorGradient(course.name),),
//                         ),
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
//                           Text("${(course.price-course.price*(course.discountRate/100)).floor()}৳", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 23, fontWeight: FontWeight.w500),),
//                           Text("-${(course.discountRate).floor()}%", style: TextStyle(color: AppColor.green,fontSize: 14,fontWeight: FontWeight.w600),),
//                         ],
//                       ),
//                       Text("${(course.price).floor()}",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.5),fontSize: 15,decoration: TextDecoration.lineThrough,fontWeight: FontWeight.w500),),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// ignore: must_be_immutable
class SubscriptionOfferCard extends StatelessWidget {
  SubscriptionOfferCard({
    Key key,
    @required this.offer,
    @required this.themeProvider,
  }) : super(key: key);

  final Offer offer;
  final ThemeProvider themeProvider;

  bool isSubscribed = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        //if(!isSubscribed) SubscriptionDialog(context: context).showOfferSubscriptionDialog(offer);
        if(!isSubscribed){
          if(offer.courseId == 'app'){
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => AppSubscriptionPaymentPage(subscriptionPlan: SubscriptionPlanProvider().subscriptionPlan,offer: offer,)));
          }else{

            Utility.showLoadingDialog(context);

            SubscriptionServices.getSubscriptionCourseOnce(offer.courseId).then((value) {

              Navigator.of(context).pop();

              if(value.data != null){
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => CourseSubscriptionPaymentPage(course: value.data,offer: offer,)));
              }else{
                showInSnackBar(context, value.errorMessage??"Error retrieve data!!", null);
              }
            });

          }
        }

      },
      child: Container(
        height: 200,
        padding: EdgeInsets.symmetric(vertical: 10),
        width: SizeConfig.screenWidth,
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              top: 45,
              child: Container(
                padding: EdgeInsets.only(left: 5,right: 10,top: 5,bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(.7),
                  gradient: AppGradientTransparent.getColorGradient("default"),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 0,vertical: 2),
                          margin: EdgeInsets.only(top: 5),
                          width: 90,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: Colors.red.withOpacity(.2),
                              borderRadius: BorderRadius.circular(20),
                              gradient: AppGradient.getColorGradient("red")
                          ),
                          child: Marquee(
                            child:Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5),
                              child: Text(" Limited Time Offer Only! ",style: TextStyle(fontSize: 10,fontWeight: FontWeight.w500,color: AppColor.red),),
                            ),
                            direction: Axis.horizontal,
                            textDirection : TextDirection.ltr,
                            animationDuration: Duration(milliseconds: 2000),
                            pauseDuration: Duration(milliseconds: 500),
                            directionMarguee: DirectionMarguee.TwoDirection,

                          ),
                        ),
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal:3.0),
                          child: Image.asset(SubjectIcon.getPath(SubjectCourse.getSubject(offer.courseId).name),width: 50, height: 55,),
                        ),
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text("${offer.offerTitle}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18, fontWeight: FontWeight.w500),),
                            Text("${offer.offerSubTitle}", maxLines: 2,softWrap: false, overflow: TextOverflow.ellipsis, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 13, fontWeight: FontWeight.w400),),
                          ],
                        )),
                      ],
                    ),
                    Expanded(child: SizedBox(),),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [

                        StreamBuilder(
                          stream: SubscriptionServices.isOfferSubscribed(offer.id),
                          builder: (context,snapshot){

                            bool isSubscribed = snapshot.data;

                            if(!snapshot.hasError && isSubscribed!=null) {
                              this.isSubscribed = isSubscribed;

                              return  InkWell(
                                onTap: null/*(){
                                  if(!isSubscribed) SubscriptionDialog(context: context).showOfferSubscriptionDialog(offer);
                                }*/,
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                                  decoration: BoxDecoration(
                                    color: isSubscribed? AppColor.defaultColor.withOpacity(.50):AppColor.defaultColor,
                                    borderRadius: BorderRadius.circular(20),
                                    gradient: AppGradientTransparent.getColorGradient("default"),
                                    //border: Border.all(color: AppColor.defaultColorLight,width: 1),
                                  ),
                                  child: Text("${isSubscribed?"You Already Purchased":"Purchase Now"}",style: TextStyle(fontSize: 12,color: themeProvider.themeColor().textColor,fontWeight: FontWeight.w500),),
                                ),
                              );
                            }else{
                              return SpinKitCircle(color: themeProvider.themeColor().defaultColor,size: 30,);
                            }
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                height: 75,
                width: 75,
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: themeProvider.themeColor().cardColor,
                  shape: BoxShape.circle,
                  boxShadow: themeProvider.themeColor().wideShadow,
                  //gradient: AppGradient.getColorGradient(course.name),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //FittedBox(child: Text("Price", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7),fontSize: 13, fontWeight: FontWeight.w500),)),
                    FittedBox(child: Text("${(offer.price).floor()}৳", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 20, fontWeight: FontWeight.w600),)),
                    FittedBox(child: Text("${offer.months} Months", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 10, fontWeight: FontWeight.w600),)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class SubscriptionCourseCard extends StatelessWidget {
  SubscriptionCourseCard({
    Key key,
    @required this.course,
    @required this.themeProvider,
  }) : super(key: key);

  final CourseSubscription course;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.pushNamed(context, CourseDetailsPage.routeName,arguments: course.id);
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 5),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(.5),
          gradient: AppGradientTransparent.getColorGradient("default"),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            CachedNetworkImage(
              placeholder: (context, url) => VideoCardShimmer(),
              errorWidget: (context, url, error) => SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.scaleDown,),
              imageUrl: course.img,
              fit: BoxFit.cover,
            ),

            Container(
              padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text("${course.name}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18, fontWeight: FontWeight.w500),),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${course.categoryName}", maxLines: 2,softWrap: false, overflow: TextOverflow.ellipsis, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 11, fontWeight: FontWeight.w400),),
                          Text("...see more", maxLines: 2,softWrap: false, overflow: TextOverflow.ellipsis, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 11, fontWeight: FontWeight.w500),),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [

                          ///Pricing
                          Text("${course.priceHalfYearly.round()}৳", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18, fontWeight: FontWeight.w500),),
                          SizedBox(width: 3,),
                          Text(" ${(course.priceMonthly * 6).round()}৳ ", style: TextStyle(decoration: TextDecoration.lineThrough,color: AppColor.red,fontSize: 13, fontWeight: FontWeight.w300),),
                        ],
                      ),
                      Spacer(),
                      InkWell(
                        onTap: (){
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => CourseSubscriptionPaymentPage(course:course)));
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColor.defaultColor,
                            borderRadius: BorderRadius.circular(20),
                            gradient: AppGradient.getColorGradient("default"),
                            //border: Border.all(color: AppColor.defaultColorLight,width: 1),
                          ),
                          child: Text("${SubscriptionProvider().getUserSubscription().courses !=null && SubscriptionProvider().getUserSubscription().courses[course.courseId] !=null?"Renew":"Purchase Now"}",style: TextStyle(fontSize: 14,color: Colors.white,fontWeight: FontWeight.w500),),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}


class SubscriptionPriceCard extends StatelessWidget {
  const SubscriptionPriceCard({
    Key key,
    @required this. themeProvider,
    @required this.currentPrice,
    @required this.regularPricePerMonth,
    @required this.totalMonths,
    @required this.title,
    this.isSelected = false
  }) : super(key: key);

  final double currentPrice;
  final double regularPricePerMonth;
  final ThemeProvider themeProvider;
  final int totalMonths;
  final String title;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 115,
      width:90,
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 80,
              padding: EdgeInsets.symmetric(horizontal: 7,vertical: 7),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(.7),
                gradient: AppGradientTransparent.getColorGradient("default"),
                borderRadius: BorderRadius.circular(10),
                border: isSelected? Border.all(color: themeProvider.themeColor().defaultColor,width: 1.5):null
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text("${currentPrice.round()}৳", textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 20, fontWeight: FontWeight.w600),),
                  Text("-${(100-(currentPrice/(regularPricePerMonth*totalMonths))*100).round()}%",textAlign: TextAlign.end, style: TextStyle(color: AppColor.green,fontSize: 12,height: .5, fontWeight: FontWeight.w600),),
                  SizedBox(height: 3,),
                  Text(" ${(regularPricePerMonth*totalMonths).round()}৳ ",textAlign: TextAlign.center, style: TextStyle(decoration: TextDecoration.lineThrough,color: AppColor.red,fontSize: 13, fontWeight: FontWeight.w500),),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              height: 24,
              width: 75,
              padding: EdgeInsets.symmetric(vertical: 2,horizontal: 5),
              decoration: BoxDecoration(
                color: themeProvider.themeColor().cardColor,
                borderRadius: BorderRadius.circular(15),
                boxShadow: themeProvider.themeColor().smallShadow,
              ),
              child: Center(child: Text(title, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 12, fontWeight: FontWeight.w500),)),
            ),
          ),
          if(isSelected)Positioned(
              bottom: 2,
              left: 2,
              child: Icon(Icons.check_circle, color: themeProvider.themeColor().defaultColor,size: 20,)
          ),
        ],
      ),
    );
  }
}