import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/payment.dart';
import 'package:prottoy/services/payment_services.dart';
import 'package:provider/provider.dart';

class PaymentHistoryPage extends StatefulWidget {
  static const String routeName = "PaymentHistoryPage";

  @override
  _PaymentHistoryPageState createState() => _PaymentHistoryPageState();
}

class _PaymentHistoryPageState extends State<PaymentHistoryPage> {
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
                          Text("Payment History", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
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
              stream: PaymentServices.getPayments(limit),
              builder: (context,snapshot){

                APIResponse<List<Payment>> apiResponse = snapshot.data;

                if(!snapshot.hasError && apiResponse != null) {
                  List<Payment> payments = apiResponse.data;

                  if(payments!=null){

                    return ListView.builder(
                      padding: EdgeInsets.only(top: 5,bottom: 80,left: 15,right: 15),
                      itemCount: payments.length,
                      itemBuilder: (context,index){

                        WidgetsBinding.instance.addPostFrameCallback((_){

                          if(limit<=payments.length && index==(limit-1)){
                            if(mounted){
                              setState(() {
                                limit+=10;
                              });
                            }
                          }

                        });
                        return Container(
                          padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                          margin: EdgeInsets.symmetric(horizontal: 0,vertical: 7),
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().cardColor,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: themeProvider.themeColor().smallShadow,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text("${DateFormat("dd MMM, yyyy").format(payments[index].date)}",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 12),),
                                  if(payments[index].isApproved != null) Expanded(child: payments[index].isApproved? Text("Approved",textAlign: TextAlign.end, style: TextStyle(fontSize: 12,color: AppColor.green),) : payments[index].isPending? Text("Pending",textAlign: TextAlign.end, style: TextStyle(fontSize: 12,color: themeProvider.themeColor().defaultColor.withOpacity(.7)),) : Text("Not Approved",textAlign: TextAlign.end, style: TextStyle(fontSize: 12,color: AppColor.red),)),
                                ],
                              ),
                              SizedBox(height: 5,),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Expanded(child: Text("${payments[index].paymentMethod}")),
                                  SizedBox(width: 5,),
                                  if(payments[index].amountRequested != null && payments[index].amountRequested != payments[index].amount) Text("${payments[index].amountRequested.toStringAsFixed(1)}৳",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 10,decoration: TextDecoration.lineThrough),),
                                  Text("${payments[index].amount} ৳",style: TextStyle(fontSize: 17),),
                                ],
                              ),
                              Divider(height: 6,),
                              Row(
                                children: [
                                  Expanded(child: Text("Acc No: ${payments[index].transAccountNo?? "__"}",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.75),fontSize: 11),)),
                                  SizedBox(width: 10,),
                                  Expanded(child: Text("Trans Id: ${payments[index].transId?? "__"}",textAlign: TextAlign.end,style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.75),fontSize: 11),)),
                                ],
                              )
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