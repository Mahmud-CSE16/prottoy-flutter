import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/balance.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/payment.dart';
import 'package:prottoy/models/payment_invoice.dart';
import 'package:prottoy/singleton/singletons.dart';

class PaymentServices {


  //get Balance
  static Stream<APIResponse<Balance>> getBalance() {
    DocumentReference balanceRef = FirebaseInstance().firestore.doc("/Payment/Payment/Users/${CurrentUserProvider().getUser().uid}");

    return balanceRef.snapshots().map((DocumentSnapshot snapshot){


      if (snapshot.exists) {

        Balance balance = Balance.fromJson(snapshot.data());

        return APIResponse<Balance>(data: balance);
      }else{
        return APIResponse<Balance>(error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError){
      return APIResponse<Balance>(error: true, errorMessage: "An Error Occurred");
    });

  }


  //get Balance
  static Future<APIResponse<PaymentInvoice>> getInvoice(String invoiceId) {
    DocumentReference balanceRef = FirebaseInstance().firestore.doc("/invoices/$invoiceId");

    return balanceRef.get().then((DocumentSnapshot snapshot){

      if (snapshot.exists) {

        PaymentInvoice invoice = PaymentInvoice.fromJson(snapshot.data());

        return APIResponse<PaymentInvoice>(data: invoice);
      }else{
        return APIResponse<PaymentInvoice>(error: true, errorMessage: "Invoice not exist");
      }
    }).catchError((onError){
      return APIResponse<PaymentInvoice>(error: true, errorMessage: "An Error Occurred");
    });

  }


  // make Payment
  static Future<APIResponse<Payment>> makePayment(Payment payment) {
    CollectionReference paymentsRef = FirebaseFirestore.instance.collection("Payment/Payment/AllPayments");


    return paymentsRef.add(payment.toJson()).then((value){

      print(value.id);

      //balance update for voucher code
      if(payment.isApproved){
        FirebaseInstance().firestore.doc("Payment/Payment/Users/${CurrentUserProvider().getUser().uid}").update({
          "amount":FieldValue.increment(payment.amount),
          "expiryDate": DateTime.now().add(Duration(days: 300)),
        }).catchError((onError){

          //set balance
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("Payment/Payment/Users/${CurrentUserProvider().getUser().uid}").set({
              "amount":FieldValue.increment(payment.amount),
              "expiryDate": DateTime.now().add(Duration(days: 300)),
            });
          }
        });
      }

      payment.id = value.id;
      return APIResponse<Payment>(data: payment);

    }).catchError((onError){
      print("onError $onError");
      return APIResponse<Payment>(error: false,errorMessage: "An Error Occurred!");
    });
  }



  // update Payment
  static Future<bool> updatePayment(Payment payment) {
    CollectionReference paymentsRef = FirebaseFirestore.instance.collection("Payment/Payment/AllPayments");


    return paymentsRef.doc(payment.id).update(payment.toJson()).then((value){

      //balance update for voucher code
      if(payment.isApproved){
        FirebaseInstance().firestore.doc("Payment/Payment/Users/${CurrentUserProvider().getUser().uid}").update({
          "amount":FieldValue.increment(payment.amount),
          "expiryDate": DateTime.now().add(Duration(days: 300)),
        }).catchError((onError){

          //set balance
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("Payment/Payment/Users/${CurrentUserProvider().getUser().uid}").set({
              "amount":FieldValue.increment(payment.amount),
              "expiryDate": DateTime.now().add(Duration(days: 300)),
            });
          }
        });
      }

      return true;
    }).catchError((onError){
      print("onError $onError");
      return false;
    });
  }



  //get Payments
  static Stream<APIResponse<List<Payment>>> getPayments(int limit) {
    CollectionReference paymentsRef = FirebaseFirestore.instance.collection("Payment/Payment/AllPayments");

    return paymentsRef.where("userId",isEqualTo: CurrentUserProvider().getUser().uid)
        .orderBy("date",descending: true)
        .limit(limit).snapshots().map((QuerySnapshot querySnapshot) {
      List<Payment> payments=[];

      payments.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        Payment payment =  Payment.fromJson(documentSnapshot.data());
        payment.id = documentSnapshot.id;
        return payment;
      }).toList());

      return APIResponse<List<Payment>>(data: payments);

    }).handleError((onError) {
      return APIResponse<List<Payment>>(error: true, errorMessage: "An Error Occurred");
    });
  }


  Future<APIResponse> getBkashToken(){
    return Future(() => APIResponse());
  }


}