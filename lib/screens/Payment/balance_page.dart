import 'package:clipboard/clipboard.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/profile_item_widget.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/singleton/balance_singleton.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/screens/Payment/add_balance_page.dart';
import 'package:prottoy/screens/Payment/payment_history_page.dart';
import 'package:prottoy/screens/Payment/voucher_page.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class BalancePage extends StatefulWidget {
  static const String routeName = "BalancePage";

  @override
  _BalancePageState createState() => _BalancePageState();
}

class _BalancePageState extends State<BalancePage> {
  ThemeProvider themeProvider;
  BalanceProvider balanceProvider;
  CurrentUserProvider currentUserProvider;

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);
    balanceProvider = Provider.of<BalanceProvider>(context);
    currentUserProvider = Provider.of<CurrentUserProvider>(context);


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
                  child: Image.asset(ScreenTopRightBG.getPath("payment"),height: 110, fit: BoxFit.fitHeight,),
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
                          Text("My Wallet", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [
                    SizedBox(height: 15,),
                   /* Builder(builder: (context){


                      if(BalanceProvider().getBalance()==null){
                        return StreamBuilder(
                          stream: PaymentServices.getBalance(),
                          builder: (context,snapshot){

                            if(snapshot.data != null) {
                              print(snapshot.data.data.amount);
                            }

                            return SizedBox();
                          },
                        );
                      }else{

                        return Column(
                          children: [
                            Text("${BalanceProvider().getBalance().amount.toStringAsFixed(1)} ৳",style: TextStyle(fontSize: 30),),
                            Text("Will expire after ${DateFormat("dd MMM, yyyy").format(BalanceProvider().getBalance().expiryDate)}",style: TextStyle(fontSize: 14,color: themeProvider.themeColor().textColor.withOpacity(.7)),),
                          ],
                        );
                      }

                    }),*/
                    Text("${balanceProvider.getBalance() != null ? balanceProvider.getBalance().amount.toStringAsFixed(1):0} ৳",style: TextStyle(fontSize: 30),),
                    // if(balanceProvider.getBalance()!=null)Text("${balanceProvider.getBalance().expiryDate.compareTo(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day))<0?"Expired at":"Will expire after"} ${DateFormat("dd MMM, yyyy").format(balanceProvider.getBalance().expiryDate)}",style: TextStyle(fontSize: 14,color: themeProvider.themeColor().textColor.withOpacity(.7)),),
                    Divider(thickness: 2,height: 30,),
                    InkWell(
                        onTap: (){
                          FlutterClipboard.copy('${currentUserProvider.getUser().uid}').then(( value ){
                            Fluttertoast.showToast(msg: "Copied to clipboard");
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                          decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(.5),
                              gradient: AppGradientTransparent.getColorGradient('default'),
                              borderRadius: BorderRadius.circular(10)
                          ),
                          child: Row(
                            children: [
                              Expanded(child: ProfileItem(themeProvider: themeProvider,text: "User ID : ${currentUserProvider.getUser().uid}",iconPath: AppSvg.getPath('uid'),)),
                              SizedBox(width: 10,),
                              Container(
                                  padding: EdgeInsets.only(left: 13,right: 13,bottom: 5,top: 3),
                                  decoration: BoxDecoration(
                                      gradient: AppGradient.getColorGradient('default'),
                                      borderRadius: BorderRadius.circular(25)
                                  ),
                                  child: Text("Copy", style: TextStyle(color: Colors.white,fontSize: 12,fontWeight: FontWeight.w500),))
                            ],
                          ),
                        )
                    ),

                    Container(
                      margin: EdgeInsets.symmetric(vertical: 20),
                      padding: EdgeInsets.only(top: 20,bottom: 30),
                      child: Center(
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: (){
                                      isInternetConnected().then((value){
                                        if(value){
                                          Navigator.of(context).pushNamed(VoucherPage.routeName);
                                        }else{
                                          showInSnackBar(context, "No Internet Connected", (){});
                                        }
                                      });
                                    },
                                    child: Container(
                                        margin: EdgeInsets.only(right: 7),
                                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                        clipBehavior: Clip.antiAlias,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            color: themeProvider.themeColor().cardColor,
                                            boxShadow: themeProvider.themeColor().wideShadow
                                        ),
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(AppSvg.getPath("diamond"),height: 35,width: 40,),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [
                                                  RightArrowWidget(size: 20,gradient: AppGradient.getColorGradient("exam"),),
                                                  SizedBox(height: 5,),
                                                  Text("Redeem Voucher",maxLines: 1, style: TextStyle(fontSize: 12,color: AppColor.blue,fontWeight: FontWeight.w500,),),
                                                ],
                                              ),
                                            )
                                          ],
                                        )
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    onTap: (){

                                     // Navigator.of(context).pushNamed(AddBalancePage.routeName);
                                      isInternetConnected().then((value){
                                        if(value){
                                          Navigator.of(context).pushNamed(AddBalancePage.routeName);
                                        }else{
                                          showInSnackBar(context, "No Internet Connected", (){});
                                        }
                                      });

                                      // DefaultDialogs(context: context).showDialog(
                                      //   text: "After copying your 'User ID'\nclick Continue.\nYou will be redirected to our google form for further instructions.",
                                      //   onSubmitText: "Continue",
                                      //   onSubmit: ()async{
                                      //     const url = 'https://docs.google.com/forms/d/e/1FAIpQLSecYqeSj-2fqaQrgXCa-mKlTt5dP5pjra0rbs-jrmcLgxxgnQ/viewform';
                                      //     if (await canLaunch(url)) {
                                      //       await launch(url);
                                      //     }
                                      //   }
                                      // );
                                    },
                                    child: Container(
                                        margin: EdgeInsets.only(left: 7),
                                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                        clipBehavior: Clip.antiAlias,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            color: themeProvider.themeColor().cardColor,
                                            boxShadow: themeProvider.themeColor().wideShadow
                                        ),
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(AppSvg.getPath("tk"),height: 40,width: 40,),
                                            SizedBox(width: 10,),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [
                                                  RightArrowWidget(size: 20,),
                                                  SizedBox(height: 5,),
                                                  Text("Add Balance",maxLines: 1, style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 12,fontWeight: FontWeight.w500,),),
                                                ],
                                              ),
                                            )
                                          ],
                                        )
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 50,),
                            Padding(
                              padding: const EdgeInsets.only(left: 20,right: 20),
                              child: Text("Feel free to reach out to us via\nour 24/7 active hotline.",textAlign: TextAlign.center,style: TextStyle(fontSize: 15,fontWeight: FontWeight.w300),),
                            ),
                            SizedBox(height: 10,),
                            InkWell(
                              onTap: () async{
                                const url = 'tel:+8801300501395';
                                if (await canLaunch(url)) {
                                  await launch(url);
                                }
                              },
                              child: Container(
                                height: 90,
                                width: 90,
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: AppGradient.getColorGradient("Physics-I"),
                                  boxShadow: themeProvider.themeColor().wideShadow
                                ),
                                child: FittedBox(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.phone_forwarded_rounded,size: 35,color: Colors.white,),
                                      Text("+8801300501395",style: TextStyle(color: Colors.white),),
                                      Text("Hotline",style: TextStyle(color: Colors.white,fontSize: 20),),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
                    SizedBox(height: 40,),
                    SizedBox(width: 200,child: DefaultButton(onPressed: (){
                      Navigator.of(context).pushNamed(PaymentHistoryPage.routeName);
                    }, buttonText: "◄  Payment History  ►")),
                    SizedBox(height: 30,),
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