import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/subscription.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:provider/provider.dart';

class SubscriptionHistoryPage extends StatefulWidget {
  static const String routeName = "SubscriptionHistoryPage";

  @override
  _SubscriptionHistoryPageState createState() => _SubscriptionHistoryPageState();
}

class _SubscriptionHistoryPageState extends State<SubscriptionHistoryPage> {
  ThemeProvider themeProvider;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController amountController = TextEditingController();

  int limit=10;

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
                          Text("Subscription History", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder(
              stream: SubscriptionServices.getSubscriptions(limit),
              builder: (context,snapshot){

                APIResponse<List<Subscription>> apiResponse = snapshot.data;

                if(!snapshot.hasError && apiResponse != null) {
                  List<Subscription> subscriptions = apiResponse.data;

                  if(subscriptions!=null){

                    return ListView.builder(
                      padding: EdgeInsets.only(top: 5,bottom: 80,left: 15,right: 15),
                      itemCount: subscriptions.length,
                      itemBuilder: (context,index){

                        WidgetsBinding.instance.addPostFrameCallback((_){

                          if(limit<=subscriptions.length && index==(limit-1)){
                            if(mounted){
                              setState(() {
                                limit+=10;
                              });
                            }
                          }

                        });
                        return Container(
                          padding: EdgeInsets.symmetric(horizontal: 15,vertical: 12),
                          margin: EdgeInsets.symmetric(horizontal: 0,vertical: 7),
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().cardColor,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: themeProvider.themeColor().smallShadow,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("${DateFormat("dd MMM, yyyy").format(subscriptions[index].date)}",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 12),),
                              SizedBox(height: 5,),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(child: Text("${subscriptions[index].course.name}",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),)),
                                  SizedBox(width: 5,),
                                  Text("${subscriptions[index].amount} ৳",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),),
                                ],
                              ),
                              Text("(${subscriptions[index].isRenew==true? "Renewed":"Purchased"})",style: TextStyle(fontSize: 12,color: themeProvider.themeColor().textColor.withOpacity(.6)),),
                              Divider(),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(CupertinoIcons.calendar_badge_plus,size: 15,),
                                      SizedBox(width: 5,),
                                      Text("Start: ${DateFormat("dd MMM, yyyy").format(subscriptions[index].course.startAt)}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 11, fontWeight: FontWeight.w500),),
                                    ],
                                  ),
                                  Expanded(child: SizedBox(width: 5,)),
                                  !subscriptions[index].course.endAt.difference(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day-1)).isNegative ? Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(CupertinoIcons.calendar_badge_minus,size: 15,),
                                      SizedBox(width: 5,),
                                      Text("Expire: ${DateFormat("dd MMM, yyyy").format(subscriptions[index].course.endAt)}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 11, fontWeight: FontWeight.w500),),
                                    ],
                                  ):Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(CupertinoIcons.calendar_badge_minus,color: AppColor.red,size: 15,),
                                      SizedBox(width: 5,),
                                      Text("Expired: ${DateFormat("dd MMM, yyyy").format(subscriptions[index].course.endAt)}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: AppColor.red,fontSize: 11, fontWeight: FontWeight.w700),)
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          )
                        );
                      },
                    );

                  }else{
                    return SizedBox();
                  }

                }else{
                  return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                }
              },
            )
          )
        ],
      ),
    );
  }
}