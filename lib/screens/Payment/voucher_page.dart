import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/payment.dart';
import 'package:prottoy/singleton/balance_singleton.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/screens/Payment/congratulation_page.dart';
import 'package:prottoy/services/payment_services.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:provider/provider.dart';

class VoucherPage extends StatefulWidget {
  static const String routeName = "VoucherPage";

  @override
  _VoucherPageState createState() => _VoucherPageState();
}

class _VoucherPageState extends State<VoucherPage> {
  ThemeProvider themeProvider;
  BalanceProvider balanceProvider;

  Widget voucherCodeWidget;

  GlobalKey<FormState> voucherCodeFormKey = GlobalKey<FormState>();
  TextEditingController voucherCodeController = TextEditingController();

  bool isVoucherCodeApplied = false;
  String voucherCodeId;

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);
    balanceProvider = Provider.of<BalanceProvider>(context);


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
                          Text("Voucher", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              alignment: Alignment.center,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 15,vertical:20),
                      margin: EdgeInsets.symmetric(horizontal: 20,vertical:20),
                      decoration: BoxDecoration(
                        color: themeProvider.themeColor().cardColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: themeProvider.themeColor().wideShadow,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 70,
                            width: 70,
                            padding: EdgeInsets.all(10),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              gradient: AppGradient.getColorGradient("default"),
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(AppSvg.getPath("giftBox"),height: 35,),
                          ),
                          SizedBox(height: 10,),
                          Text( CurrentUserProvider().getUser().name, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 20, fontWeight: FontWeight.w500),),
                          if(CurrentUserProvider().getUser().level != null ||  CurrentUserProvider().getUser().level != "") Text( CurrentUserProvider().getUser().level , style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 13),),
                          SizedBox(height: 20,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text( "Enter your voucher code to add balance to your wallet. You can purchase any course with your wallet balance.", textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 15, fontWeight: FontWeight.w400),),
                              SizedBox(height: 20,),
                              Form(
                                key: voucherCodeFormKey,
                                child: CustomTextFormField(
                                    controller: voucherCodeController,
                                    themeProvider: themeProvider,
                                    enabled: true,
                                    validator: (value){
                                      if(value.isEmpty){
                                        return "Field can't be empty";
                                      }
                                      return null;
                                    },
                                    labelAndHintText: 'Voucher Code',
                                    keyboardType:TextInputType.text,
                                    prefixIcon: null,
                                    onChanged: (value){}
                                ),
                              ),
                              if(voucherCodeWidget!=null) Padding(
                                padding: const EdgeInsets.only(top:8.0),
                                child: voucherCodeWidget,
                              ),
                              SizedBox(height: 20,),
                              isVoucherCodeApplied?SpinKitCircle(color: themeProvider.themeColor().defaultColor,) : DefaultButton(onPressed: () async{
                                if(voucherCodeFormKey.currentState.validate())  {

                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                    setState(() {
                                      isVoucherCodeApplied = true;
                                    });
                                  });

                                  await SubscriptionServices.getVoucherCode(voucherCodeController.text).then((voucherCode) async {
                                    if(voucherCode!=null){
                                      if(voucherCode.isUsed){
                                        setState(() {
                                          voucherCodeId = "";
                                          isVoucherCodeApplied = false;

                                          voucherCodeWidget =  RichText(
                                            text: TextSpan(
                                                style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
                                                children: [
                                                  TextSpan(
                                                      text: "This voucher code is "
                                                  ),
                                                  TextSpan(
                                                    text: "Used",style: TextStyle(color: AppColor.red,fontWeight: FontWeight.w500),
                                                  ),
                                                  TextSpan(
                                                      text: "."
                                                  ),
                                                ]
                                            ),
                                          );
                                        });
                                      }else if(voucherCode.expiryDate.compareTo(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day))<0){
                                        setState(() {
                                          voucherCodeId = "";
                                          isVoucherCodeApplied = false;

                                          voucherCodeWidget =  RichText(
                                            text: TextSpan(
                                                style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
                                                children: [
                                                  TextSpan(
                                                      text: "This voucher code is "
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
                                          voucherCodeId = voucherCode.id;
                                          voucherCodeWidget = null;
                                        });


                                        //payment
                                        Payment payment = Payment(userId: CurrentUserProvider().getUser().uid,amount: voucherCode.amount,date: DateTime.now(),paymentMethod: "Voucher code",transId: "Voucher_$voucherCodeId",isApproved: true, isPending: false);

                                        APIResponse<Payment> value = await PaymentServices.makePayment(payment);

                                        if(value.data!=null){

                                          //update voucherCode
                                          SubscriptionServices.updateVoucherCode(voucherCodeId);

                                          Navigator.of(context).pushReplacementNamed(CongratulationPage.routeName,arguments: "You got ${voucherCode.amount} ৳.");

                                        }else{
                                          Fluttertoast.showToast(msg: "Is not redeem the voucher");
                                        }

                                      }
                                    }else{
                                      setState(() {
                                        isVoucherCodeApplied = false;
                                        voucherCodeWidget = RichText(
                                          text: TextSpan(
                                              style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
                                              children: [
                                                TextSpan(
                                                    text: "This voucher code is "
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
                                }

                              }, buttonText: "Redeem Voucher")
                            ],
                          ),
                        ],
                      ),
                    )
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