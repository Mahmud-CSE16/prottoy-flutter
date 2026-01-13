import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_sslcommerz/model/SSLCTransactionInfoModel.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/payment/bkash_payment_webview.dart';
import 'package:prottoy/common/payment/sslcommerz.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/payment.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/screens/Subscription/thank_you_page.dart';
import 'package:prottoy/services/payment_services.dart';
import 'package:provider/provider.dart';

class AddBalancePage extends StatefulWidget {
  static const String routeName = "AddBalancePage";

  @override
  _AddBalancePageState createState() => _AddBalancePageState();
}

class _AddBalancePageState extends State<AddBalancePage> {
  ThemeProvider themeProvider;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController amountController = TextEditingController();
  // TextEditingController transIdController = TextEditingController();
  TextEditingController transAccountController = TextEditingController();

  double amount;
  //Account selectedAccount = Account(name: "SSLCommerz",accountNumber: "01300501395");
  bool isSubmit = false;
  String selectedPaymentMethod = "bKash"; //"SSLCommerz", "bKash",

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
                          Text("Add Balance", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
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
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    SizedBox(height: 15,),
                    Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text("Type the balance amount you want to add to your wallet.",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500),),
                          SizedBox(height: 8,),
                          CustomTextFormField(
                            controller: amountController,
                            validator: (value){
                              if(value.isEmpty){
                                return "Amount field can't be empty";
                              }else{
                                amount = double.tryParse(value)?? null;

                                print(amount);
                                if(amount==null){
                                  return "Please use correct format";
                                }else if(amount<10){
                                  return "Amount should be at least 10৳";
                                }
                              }
                            },
                            themeProvider: themeProvider,
                            labelAndHintText: 'Amount',
                            keyboardType:TextInputType.number,
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(13.0),
                              child: SvgPicture.asset(AppSvg.getPath("tk"),height: 25,),
                            ),
                            onChanged: (value){
                              setState(() {
                                amount = double.tryParse(value)?? null;
                              });
                            },
                          ),
                          //SizedBox(height: 15,),

                          //Text("SELECT SEND MONEY OPTION",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500),),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: Account.getAccounts().map((account){
                          //     return Expanded(
                          //         child: Center(
                          //             child: FittedBox(
                          //                 child: InkWell(
                          //                   onTap: (){
                          //                     // setState(() {
                          //                     //   selectedAccount = account;
                          //                     // });
                          //                   },
                          //                   child: Container(
                          //                       width: 120,
                          //                       height: 70,
                          //                       margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                          //                       decoration: BoxDecoration(
                          //                           borderRadius: BorderRadius.circular(10),
                          //                           border: Border.all(color: selectedAccount.name == account.name? themeProvider.themeColor().defaultColor : themeProvider.themeColor().defaultColor.withOpacity(.2),width: 1)
                          //                       ),
                          //                       child: Stack(
                          //                         children: [
                          //                           Padding(
                          //                             padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                          //                             child: SvgPicture.asset(AccountIcon.getPath(account.name),width: 100,),
                          //                           ),
                          //                           if(selectedAccount.name == account.name)Positioned(
                          //                               top: 0,
                          //                               right: 0,
                          //                               child: Icon(Icons.check_circle, color: themeProvider.themeColor().defaultColor,size: 20,)
                          //                           ),
                          //                         ],
                          //                       )
                          //                   ),
                          //                 )
                          //             )
                          //         )
                          //     );
                          //   }).toList(),
                          // ),

                          // InkWell(
                          //     onTap: (){
                          //       FlutterClipboard.copy("${selectedAccount.accountNumber}").then(( value ){
                          //         Fluttertoast.showToast(msg: "Acc no. copied to clipboard");
                          //       });
                          //     },
                          //     child: Container(
                          //       padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                          //       decoration: BoxDecoration(
                          //           color: Colors.blue.withOpacity(.5),
                          //           gradient: AppGradientTransparent.getColorGradient('default'),
                          //           borderRadius: BorderRadius.circular(10)
                          //       ),
                          //       child: Row(
                          //         children: [
                          //           Expanded(child: Align(alignment: Alignment.centerLeft,child: ProfileItem(themeProvider: themeProvider,text: "${selectedAccount.name} Acc No: ${selectedAccount.accountNumber}",iconPath: AccountIcon.getPath('${selectedAccount.name}'),))),
                          //           SizedBox(width: 10,),
                          //           Container(
                          //               padding: EdgeInsets.only(left: 13,right: 13,bottom: 5,top: 3),
                          //               decoration: BoxDecoration(
                          //                   gradient: AppGradient.getColorGradient('default'),
                          //                   borderRadius: BorderRadius.circular(25)
                          //               ),
                          //               child: Text("Copy", style: TextStyle(color: Colors.white,fontSize: 12,fontWeight: FontWeight.w500),))
                          //         ],
                          //       ),
                          //     )
                          // ),
                          //
                          // SizedBox(height: 5,),
                          //
                          // //Text("Send ${amount!=null? "$amount ৳":""} to ${selectedAccount.accountNumber} by ${selectedAccount.name}"),
                          // if(amount!=null) RichText(
                          //   text: TextSpan(
                          //     style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 13),
                          //     children: [
                          //       TextSpan(text:"Send  "),
                          //       TextSpan(text:"$amount৳",style: TextStyle(color: themeProvider.themeColor().defaultColor, fontSize: 15)),
                          //       TextSpan(text:"  to  "),
                          //       TextSpan(text:"${selectedAccount.accountNumber}",style: TextStyle(color: themeProvider.themeColor().defaultColor, fontSize: 15)),
                          //       TextSpan(text:"  by  "),
                          //       TextSpan(text:"${selectedAccount.name}.",style: TextStyle(color: themeProvider.themeColor().defaultColor, fontSize: 15)),
                          //     ]
                          //   ),
                          // ),
                          SizedBox(height: 20,),

                          //Text("Insert the phone number from which you sent the amount.",style: TextStyle(fontSize: 11,fontWeight: FontWeight.w500),),
                          Text("Insert the phone number",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500),),
                          SizedBox(height: 8,),
                          CustomTextFormField(
                            controller: transAccountController,
                            validator: (String value){
                              if(value.isEmpty){
                                return "Transaction id can't be empty";
                              }else if(value.isNotEmpty && value.length<11){
                                return "Transaction id at least 11 digits";
                              }
                              return null;
                            },
                            themeProvider: themeProvider,
                            //labelAndHintText: '${selectedAccount.name} Account Number',
                            labelAndHintText: 'Account Number',
                            keyboardType:TextInputType.number,
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(13.0),
                              child: SvgPicture.asset(AppSvg.getPath("transAcc"),height: 25,),
                            ),
                            onChanged: (value){},
                          ),
                          SizedBox(height: 15,),

                          // Text("Input the transaction ID after you have sent the amount.",style: TextStyle(fontSize: 11,fontWeight: FontWeight.w500),),
                          // SizedBox(height: 5,),
                          // CustomTextFormField(
                          //   controller: transIdController,
                          //   validator: (value){
                          //     // if(value==null){
                          //     //   return "Field can't be empty";
                          //     // }
                          //     return null;
                          //   },
                          //   themeProvider: themeProvider,
                          //   labelAndHintText: 'Transaction Id',
                          //   keyboardType:TextInputType.text,
                          //   prefixIcon: Padding(
                          //     padding: const EdgeInsets.all(13.0),
                          //     child: SvgPicture.asset(AppSvg.getPath("transId"),height: 25,),
                          //   ),
                          //   onChanged: (value){},
                          // ),
                          // SizedBox(height: 15,),
                        ],
                      )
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

                    SizedBox(height: 20,),

                    isSubmit? SpinKitCircle(color: themeProvider.themeColor().defaultColor,) : Center(
                      child: SizedBox(
                          width: 170,
                          child: DefaultButton(onPressed: () async{

                            if(formKey.currentState.validate()){

                              Payment payment = Payment(userId: CurrentUserProvider().getUser().uid,amount: amount,date: DateTime.now(),paymentMethod:selectedPaymentMethod,transAccountNo: transAccountController.text,isApproved: true,isPending: false);

                              if(selectedPaymentMethod == "SSLCommerz"){
                                print("SSLCommerz Payment");
                                //Make Payment
                                SSLCTransactionInfoModel sslcTransaction = await SSLCommerzPayment.sslCommerzAddBalancePayment(payment);

                                if(sslcTransaction != null && sslcTransaction.tranId != null){

                                  payment.transId = sslcTransaction.tranId;

                                  //Make Payment
                                  setState(() {
                                    isSubmit = true;
                                  });
                                  PaymentServices.makePayment(payment).then((value){

                                    setState(() {
                                      isSubmit = false;
                                    });

                                    if(value.data!=null){
                                      Navigator.of(context).pushReplacementNamed(ThankYouPage.routeName,arguments: "Thank you❤️️!\n️$amount tk added to your wallet.");
                                    }else{
                                      showInSnackBar(context,"Payment Failed",null,durationInSeconds: 5);
                                    }
                                  });

                                }else{
                                  showInSnackBar(context, "Transaction Failed!", null);
                                }

                              }else if(selectedPaymentMethod == "bKash"){
                                print("bKash Payment");
                                String returnUrl = await Navigator.of(context).push(MaterialPageRoute(builder: (context)=>BkashPaymentWebView(amount: payment.amount.floor(),courseId: "wallet_payment",courseName: "Wallet Payment",categoryId: "payment",phoneNumber: payment.transAccountNo.substring(payment.transAccountNo.length-11),) ));
                                if(returnUrl != null && returnUrl.isNotEmpty){
                                  print(returnUrl);

                                  var paymentID = Uri.parse(returnUrl).queryParameters['paymentID'];
                                  var merchantInvoiceNumber = Uri.parse(returnUrl).queryParameters['merchantInvoiceNumber'];
                                  var statusCode = Uri.parse(returnUrl).queryParameters['statusCode'];
                                  var statusMessage = Uri.parse(returnUrl).queryParameters['statusMessage'];


                                  setState(() {
                                    isSubmit = true;
                                  });


                                  PaymentServices.getInvoice(merchantInvoiceNumber).then((value){
                                    if(value.data != null){
                                      if(value.data.transactionStatus == "Completed"){
                                        payment.transId = paymentID;
                                        //Make Payment
                                        PaymentServices.makePayment(payment).then((value){

                                          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                                            setState(() {
                                              isSubmit = false;
                                            });
                                          });

                                          if(value.data!=null){
                                            Navigator.of(context).pushReplacementNamed(ThankYouPage.routeName,arguments: "Thank you❤️️!\n️$amount tk added to your wallet.");
                                          }else{
                                            showInSnackBar(context,"Payment Failed",null,durationInSeconds: 5);
                                          }
                                        });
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


                                }else{

                                }
                              }

                            }

                          }, buttonText: "Submit")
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


/*    sslcommerz.payNow().then((result){
      if (result.status.toLowerCase() == "failed") {
        showInSnackBar(context, "Transaction Failed!", null);

        //print("the response is: " + result.message.toString() + " code: " + result.code);
      } else {

        setState(() {
          isSubmit = true;
        });

        SSLCTransactionInfoModel model = result;

        //isApproved: true, isPending: false

        payment.isApproved = true;
        payment.isPending = false;
        payment.paymentMethod = "SSLCommerz";
        payment.transId = result.tranId;

        PaymentServices.updatePayment(payment).then((value){

          setState(() {
            isSubmit = false;
          });

          if(value){
            Navigator.of(context).pushReplacementNamed(ThankYouPage.routeName,arguments: "Thank you❤️️!\nSuccessfully added ️${model.amount} tk to your wallet.");
          }else{
            showInSnackBar(context,"Transaction Failed",(){},durationInSeconds: 3);
          }

        });

        // Fluttertoast.showToast(
        //     msg: "Transaction ${model.status}: Amount ${model.amount} TK",
        //     toastLength: Toast.LENGTH_SHORT,
        //     //gravity: ToastGravity.CENTER,
        //     timeInSecForIosWeb: 1,
        //     backgroundColor: Colors.black,
        //     textColor: Colors.white,
        //     fontSize: 16.0);
      }
    });*/