import 'package:flutter/cupertino.dart';
import 'package:flutter_sslcommerz/model/SSLCCustomerInfoInitializer.dart';
import 'package:flutter_sslcommerz/model/SSLCSdkType.dart';
import 'package:flutter_sslcommerz/model/SSLCTransactionInfoModel.dart';
import 'package:flutter_sslcommerz/model/SSLCommerzInitialization.dart';
import 'package:flutter_sslcommerz/model/SSLCurrencyType.dart';
import 'package:flutter_sslcommerz/model/sslproductinitilizer/General.dart';
import 'package:flutter_sslcommerz/model/sslproductinitilizer/SSLCProductInitializer.dart';
import 'package:flutter_sslcommerz/sslcommerz.dart';
import 'package:prottoy/common/snakbar.dart';
import 'package:prottoy/models/payment.dart';
import 'package:prottoy/models/subscription.dart';
import 'package:prottoy/singleton/user.dart';

class SSLCommerzPayment{
  static Future<SSLCTransactionInfoModel> sslCommerzSubscriptionPayment(Subscription subscription) async {

    Sslcommerz sslcommerz = Sslcommerz(
        initializer: SSLCommerzInitialization(
          //Use the ipn if you have valid one, or it will fail the transaction.
          //ipn_url: "www.ipnurl.com",
            multi_card_name: "" /*"visa,master,bkash,nagad,rocket"*/,
            currency: SSLCurrencyType.BDT,
            product_category: "Subscription",
            sdkType: SSLCSdkType.LIVE,
            //store_id: "mahmu5fbfc3c992d6a", // test
            store_id: "prottoycombdlive", //live
            //store_passwd: "mahmu5fbfc3c992d6a@ssl", //test
            store_passwd: "62F4EF0BBAEB826532", //live
            total_amount: subscription.amount,
            tran_id: subscription.course.courseId+"_"+DateTime.now().millisecondsSinceEpoch.toString())
        )
        .addCustomerInfoInitializer(customerInfoInitializer: SSLCCustomerInfoInitializer(
            customerState: CurrentUserProvider().getUser().district,
            customerName: CurrentUserProvider().getUser().name,
            customerEmail: CurrentUserProvider().getUser().email,
            customerAddress1: CurrentUserProvider().getUser().address,
            customerCity: CurrentUserProvider().getUser().district,
            customerPostCode: "",
            customerCountry: "Bangladesh",
            customerPhone: CurrentUserProvider().getUser().phone)
        ).addProductInitializer(sslcProductInitializer: SSLCProductInitializer(
            productCategory: "Subscription",
            productName: subscription.course.name,
            general: General(general: subscription.description, productProfile: 'App Subscription')
        ));


    SSLCTransactionInfoModel result = await sslcommerz.payNow();
    print(result.status);
    if (result.status.toLowerCase() == "failed") {
      //print("the response is: " + result.message.toString() + " code: " + result.code);
      return null;
    } else {
      return result;
    }


  }



  static Future<SSLCTransactionInfoModel> sslCommerzAddBalancePayment(Payment payment) async {

    Sslcommerz sslcommerz = Sslcommerz(
        initializer: SSLCommerzInitialization(
          //Use the ipn if you have valid one, or it will fail the transaction.
          //ipn_url: "www.ipnurl.com",
            multi_card_name: "" /*"visa,master,bkash,nagad,rocket"*/,
            currency: SSLCurrencyType.BDT,
            product_category: "Add Balance",
            sdkType: SSLCSdkType.LIVE,
            //store_id: "mahmu5fbfc3c992d6a", // test
            store_id: "prottoycombdlive", //live
            //store_passwd: "mahmu5fbfc3c992d6a@ssl", //test
            store_passwd: "62F4EF0BBAEB826532", //live
            total_amount: payment.amount,
            tran_id: "AddBalance_"+DateTime.now().millisecondsSinceEpoch.toString())
    )
        .addCustomerInfoInitializer(
        customerInfoInitializer: SSLCCustomerInfoInitializer(
            customerState: CurrentUserProvider().getUser().district,
            customerName: CurrentUserProvider().getUser().name,
            customerEmail: CurrentUserProvider().getUser().email,
            customerAddress1: CurrentUserProvider().getUser().address,
            customerCity: CurrentUserProvider().getUser().district,
            customerPostCode: "",
            customerCountry: "Bangladesh",
            customerPhone: payment.transAccountNo)
    );


    SSLCTransactionInfoModel result = await sslcommerz.payNow();
    print(result.status);
    if (result.status.toLowerCase() == "failed") {
      //print("the response is: " + result.message.toString() + " code: " + result.code);
      return null;
    } else {
      return result;
    }

  }
}