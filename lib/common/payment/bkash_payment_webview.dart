import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/singleton/singletons.dart';


class BkashPaymentWebView extends StatefulWidget {

  static const String routeName = "Payment3DAuthScreen";

  const BkashPaymentWebView({Key key, @required this.amount, @required this.courseId, @required this.courseName, @required this.categoryId, @required this.phoneNumber}) : super(key: key);

  final int amount;
  final String courseId;
  final String courseName;
  final String categoryId;
  final String phoneNumber;

  @override
  _BkashPaymentWebViewState createState() => _BkashPaymentWebViewState();
}

class _BkashPaymentWebViewState extends State<BkashPaymentWebView> {


  double _progress = 0;
  InAppWebViewController inAppWebViewController;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: (){

      },
      child: Scaffold(
        appBar:  AppBar(
          title: const Text("Payment",style: TextStyle(color: Colors.white),),
          backgroundColor: Color(0xFFd12053),
        ),
        body: Stack(
          children: [
            InAppWebView(
              // initialUrlRequest: URLRequest(
              //     url: Uri.parse("https://payments.securetrading.net/process/payments/choice"),
              //     method: 'POST',
              //     body: Uint8List.fromList(utf8.encode("sitereference=${getSiteReference()}&stprofile=default&currencyiso3a=${CommonSingleTon().countryFrom.currencyCode}&mainamount=${(double.tryParse(CommonSingleTon().recipient.totalToPay1)??0).toStringAsFixed(2)}&version=2&transaction_id=${CommonSingleTon().summary.transcationId}&stextraurlredirectfields=transaction_id&payment_from=app&stextraurlredirectfields=payment_from&ruleidentifier=STR-6&successfulurlredirect=${baseUrl()}trustpayRedirect")),
              //     headers: {
              //       'Content-Type': 'application/x-www-form-urlencoded'
              //     }
              // ),
              initialUrlRequest: URLRequest(
                  url: Uri.parse("https://www.prottoy.com.bd/app-checkout?uid=${CurrentUserProvider().getUser().uid}&amount=${widget.amount}&courseId=${widget.courseId}&courseName=${widget.courseName}&categoryId=${widget.categoryId}&phoneNumber=${widget.phoneNumber}")  //01770618575
                  //url: Uri.parse("https://www.prottoy.com.bd/app-payment?paymentID=TR00116B1663514057771&status=success")  //01770618575
              ),
              onWebViewCreated: (controller){
                inAppWebViewController = controller;
              },
              onProgressChanged: (controller, progress){
                setState(() {
                  _progress = progress/100;
                });
              },
              onLoadStart: (controller, uri) {
                String url = Uri.decodeFull(uri.toString());
                print(url);
                if(uri.toString().contains("payment-confirmation")){
                  Navigator.of(context).pop(url);
                }

              },
              onLoadStop: (controller, uri) async {
                // String url = Uri.decodeFull(uri.toString());
                // print(url);
                // if(uri.toString().contains("payment-confirmation")){
                //   Navigator.of(context).pop(url);
                // }
              },
            ),
            _progress < 1? SizedBox(
              height: 5,
              child: LinearProgressIndicator(
                value: _progress,
                color: AppColor.defaultColor,
                backgroundColor: AppColor.defaultColorLight.withOpacity(.2),
              ),
            ):const SizedBox()
          ],
        ),
      ),
    );
  }

}

