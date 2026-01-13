import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/course_subscription.dart';
import 'package:prottoy/models/instructor.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/promo_code.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/models/subscription.dart';
import 'package:prottoy/models/subscription_plan.dart';
import 'package:prottoy/models/user_subscription.dart';
import 'package:prottoy/models/voucher_code.dart';

class SubscriptionServices {


  //get SubscriptionPlan
  static Stream<APIResponse<SubscriptionPlan>> getSubscriptionPlan() {
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("Payment/SubscriptionPlan");

    return subscriptionRef.snapshots().map((DocumentSnapshot snapshot){


      if (snapshot.exists) {

        SubscriptionPlan subscriptionPlan = SubscriptionPlan.fromJson(snapshot.data());

        return APIResponse<SubscriptionPlan>(data: subscriptionPlan);
      }else{
        return APIResponse<SubscriptionPlan>(error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError){
      return APIResponse<SubscriptionPlan>(error: true, errorMessage: "An Error Occurred");
    });

  }

  //getSubscriptionCourses
  static Stream<APIResponse<List<CourseSubscription>>> getSubscriptionCourses({bool isFeature = false}) {
    CollectionReference notificationRef = FirebaseInstance().firestore.collection("Payment/SubscriptionPlan/Courses");

    Query query = notificationRef.where("isActive",isEqualTo: true);
    if(isFeature){
      query = notificationRef.where("isActive",isEqualTo: true).where("isFeature",isEqualTo: true);
    }
    return query.orderBy("serial").snapshots().map((QuerySnapshot querySnapshot){
      List<CourseSubscription> courses =[];

      courses.addAll(querySnapshot.docs.map((documentSnapshot) {
        CourseSubscription course = CourseSubscription.fromJson(documentSnapshot.data());
        course.id = documentSnapshot.id;
        return course;
      }).toList());

      return APIResponse<List<CourseSubscription>>(data: courses);

    }).handleError((onError){
      return APIResponse<List<CourseSubscription>>(error: true, errorMessage: "An Error Occurred");
    });
  }

  //addSubscriptionCourse
  static Future<bool> addSubscriptionCourse(String courseId,CourseSubscription courseSubscription) {
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("Payment/SubscriptionPlan/Courses/$courseId");

    return subscriptionRef.set(courseSubscription.toJson()).then((value) => true ).onError((error, stackTrace) => false);

  }

  //getSubscriptionCourse
  static Stream<APIResponse<CourseSubscription>> getSubscriptionCourse(String courseId) {
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("Payment/SubscriptionPlan/Courses/$courseId");

    return subscriptionRef.snapshots().map((DocumentSnapshot snapshot){

      if (snapshot.exists) {

        CourseSubscription course = CourseSubscription.fromJson(snapshot.data());
        course.id = snapshot.id;

        return APIResponse<CourseSubscription>(data: course);
      }else{
        return APIResponse<CourseSubscription>(error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError){
      return APIResponse<CourseSubscription>(error: true, errorMessage: "An Error Occurred");
    });

  }

  //getSubscriptionCourseOnce
  static Future<APIResponse<CourseSubscription>> getSubscriptionCourseOnce(String courseId) {
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("Payment/SubscriptionPlan/Courses/$courseId");

    return subscriptionRef.get().then((DocumentSnapshot snapshot){

      if (snapshot.exists) {

        CourseSubscription course = CourseSubscription.fromJson(snapshot.data());
        course.id = snapshot.id;

        return APIResponse<CourseSubscription>(data: course);
      }else{
        return APIResponse<CourseSubscription>(error: true, errorMessage: "An Error Occurred");
      }
    }).catchError((Object onError){
      return APIResponse<CourseSubscription>(error: true, errorMessage: "An Error Occurred");
    });

  }


  //addInstructor
  static Future<bool> addInstructor(String instructorId, Instructor instructor) {
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("Executives/TeacherPanel/teachers/$instructorId");

    return subscriptionRef.set(instructor.toJson()).then((value) => true).onError((error, stackTrace) => false);

  }


  //getInstructor
  static Stream<APIResponse<Instructor>> getInstructor(String instructorId) {
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("Executives/TeacherPanel/teachers/$instructorId");

    return subscriptionRef.snapshots().map((DocumentSnapshot snapshot){

      if (snapshot.exists) {

        Instructor instructor = Instructor.fromJson(snapshot.data());

        return APIResponse<Instructor>(data: instructor);
      }else{
        return APIResponse<Instructor>(error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError){
      return APIResponse<Instructor>(error: true, errorMessage: "An Error Occurred");
    });

  }

  //get Offers
  static Stream<APIResponse<List<Offer>>> getOffers() {
    CollectionReference notificationRef = FirebaseInstance().firestore.collection("Payment/SubscriptionPlan/Offers");


    return notificationRef.where("isActive",isEqualTo: true).orderBy("publishedAt",descending: true).snapshots().map((QuerySnapshot querySnapshot){
      List<Offer> offers =[];

      offers.addAll(querySnapshot.docs.map((documentSnapshot) {
        Offer offer = Offer.fromJson(documentSnapshot.data());
        offer.id = documentSnapshot.id;
        return offer;
      }).toList());

      return APIResponse<List<Offer>>(data: offers);

    }).handleError((onError){
      return APIResponse<List<Offer>>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //add offer subscriber
  static Future<bool> addOfferSubscriber(String offerId) async{
    //subscriber add
    return FirebaseInstance().firestore.doc("Payment/SubscriptionPlan/Offers/$offerId/subscribers/${CurrentUserProvider().getUser().uid}").set({
      "dateTime":DateTime.now()
    }).then((value){
      return true;
    }).catchError((onError){
      print(onError.message);
      return false;
    });
  }

  //isOfferSubscribed
  static Stream<bool> isOfferSubscribed(String offerId){
    //subscriber add
    return FirebaseInstance().firestore.doc("Payment/SubscriptionPlan/Offers/$offerId/subscribers/${CurrentUserProvider().getUser().uid}").snapshots().map((DocumentSnapshot documentSnapshot){

      if(documentSnapshot.exists){
        return true;
      }else{
        return false;
      }

    }).handleError((onError){
      print(onError.message);
      return false;
    });
  }


  //get UserSubscription
  static Stream<APIResponse<UserSubscription>> getUserSubscription() {
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("Payment/Subscription/Users/${CurrentUserProvider().getUser().uid}");

    return subscriptionRef.snapshots().map((DocumentSnapshot snapshot){


      if (snapshot.exists) {
        UserSubscription userSubscription = UserSubscription.fromJson(snapshot.data());

        return APIResponse<UserSubscription>(data: userSubscription);
      }else{
        return APIResponse<UserSubscription>(error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError){
      return APIResponse<UserSubscription>(error: true, errorMessage: "An Error Occurred");
    });

  }


  // make Subscription
  static Future<bool> makeSubscription(Subscription subscription) async{
    CollectionReference subscriptionRef = FirebaseFirestore.instance.collection("Payment/Subscription/AllSubscriptions");


    return subscriptionRef.add(subscription.toJson()).then((value){



      if(subscription.paymentMethod == "AppWallet"){
        //balance update
        FirebaseInstance().firestore.doc("Payment/Payment/Users/${CurrentUserProvider().getUser().uid}").update({
          "amount":FieldValue.increment(-subscription.amount),
        }).catchError((onError){
          //set balance
          /*if(onError.code == "not-found"){
          FirebaseInstance().firestore.doc("Payment/Payment/Users/${CurrentUserProvider().getUser().uid}").set({
            "amount":0,
            "expiryDate": DateTime.now(),
          });
        }*/
        });
      }


      //user subscription
      UserSubscription userSubscription = SubscriptionProvider().getUserSubscription();

      // add course to user subscription
      if(subscription.course.courseId == "app"){
        if(userSubscription!=null){
          userSubscription.app = subscription.course;
        }else{
          userSubscription = new UserSubscription(app: subscription.course);
        }
      }else if(subscription.course.courseId == "questionBank"){
        if(userSubscription!=null){
          userSubscription.questionBank = subscription.course;
        }else{
          userSubscription = new UserSubscription(questionBank: subscription.course);
        }
      }else{
        if(userSubscription!=null){
          if(userSubscription.courses == null){
            userSubscription.courses = Map<String,UserSubscriptionCourse>();
          }
          userSubscription.courses[subscription.course.courseId] = subscription.course;
        }else{

          var subjects = Map<String,UserSubscriptionCourse>();
          subjects ={
            subscription.course.courseId : subscription.course
          };

          userSubscription = new UserSubscription(courses: subjects);
        }
      }

      if(subscription.amount == 0){
        userSubscription.isFreeSubscriptionUsed = true;
      }

      //subscription added
      FirebaseInstance().firestore.doc("Payment/Subscription/Users/${CurrentUserProvider().getUser().uid}").set(userSubscription.toJson()).catchError((onError){
            print(onError.message);
      });

      return true;
    }).catchError((onError){
      print("onError $onError");
      return false;
    });
  }


  //get Subscriptions
  static Stream<APIResponse<List<Subscription>>> getSubscriptions(int limit) {
    CollectionReference paymentsRef = FirebaseFirestore.instance.collection("Payment/Subscription/AllSubscriptions");

    return paymentsRef.where("userId",isEqualTo: CurrentUserProvider().getUser().uid)
        .orderBy("date",descending: true)
        .limit(limit).snapshots().map((QuerySnapshot querySnapshot) {
      List<Subscription> subscriptions=[];

      subscriptions.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        Subscription subscription =  Subscription.fromJson(documentSnapshot.data());
        return subscription;
      }).toList());

      return APIResponse<List<Subscription>>(data: subscriptions);

    }).handleError((onError) {
      return APIResponse<List<Subscription>>(error: true, errorMessage: "An Error Occurred");
    });

  }


  //get PromoCode
  static Future<PromoCode> getPromoCode(String code) async{
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("Payment/Discount/PromoCodes/$code");

     return  subscriptionRef.get().then((DocumentSnapshot snapshot){


      if (snapshot.exists) {

        PromoCode promoCode = PromoCode.fromJson(snapshot.data());
        promoCode.id = snapshot.id;


        return promoCode;
      }else{
        return null;
      }
    }).catchError((Object onError){
      return null;
    });
  }


  //get VoucherCode
  static Future<VoucherCode> getVoucherCode(String code) async{
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("Payment/Discount/VoucherCodes/$code");

    return subscriptionRef.get().then((DocumentSnapshot snapshot){


      if (snapshot.exists) {

        VoucherCode voucherCode = VoucherCode.fromJson(snapshot.data());
        voucherCode.id = snapshot.id;

        //SubscriptionProvider().setUserSubscription(userSubscription);

        return voucherCode;
      }else{
        return null;
      }
    }).catchError((onError){
      return null;
    });
  }


  //update VoucherCode
  static Future<bool> updateVoucherCode(String code) async{
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("Payment/Discount/VoucherCodes/$code");

    return subscriptionRef.update({
      "isUsed": true
    }).then((value){
      return true;
    }).catchError((onError){
      return false;
    });
  }



  //get UserDiscountRate
  static Stream<DocumentSnapshot> getUserDiscountRate() {
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("Payment/Discount/UserDiscount/userDiscountRate");

    return subscriptionRef.snapshots().map((DocumentSnapshot snapshot){

      return snapshot;

    }).handleError((Object onError){
      return null;
    });

  }
}