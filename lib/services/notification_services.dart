import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/push_notificaton.dart';
import 'package:prottoy/singleton/singletons.dart';

class NotificationServices {

  //get notification
  static Stream<APIResponse<List<PushNotification>>> getNotifications(int limit) {
    CollectionReference notificationRef = FirebaseInstance().firestore.collection("PushNotification");


    return notificationRef.orderBy("createdAt",descending: true).limit(limit).snapshots().map((QuerySnapshot querySnapshot){
      List<PushNotification> pushNotifications =[];

      pushNotifications.addAll(querySnapshot.docs.map((documentSnapshot) {
        PushNotification pushNotification = PushNotification.fromJson(documentSnapshot.data());
        return pushNotification;
      }).toList());

      return APIResponse<List<PushNotification>>(data: pushNotifications);

    }).handleError((onError){
      return APIResponse<List<PushNotification>>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //get unseen notification
  static Stream<APIResponse<List<PushNotification>>> getUnseenNotifications(DateTime dateTime,int limit) {
    CollectionReference notificationRef = FirebaseInstance().firestore.collection("PushNotification");


    return notificationRef.where("createdAt",isGreaterThanOrEqualTo: dateTime).orderBy("createdAt",descending: true).limit(limit).snapshots().map((QuerySnapshot querySnapshot){
      List<PushNotification> pushNotifications =[];

      pushNotifications.addAll(querySnapshot.docs.map((documentSnapshot) {
        PushNotification pushNotification = PushNotification.fromJson(documentSnapshot.data());
        return pushNotification;
      }).toList());

      return APIResponse<List<PushNotification>>(data: pushNotifications);

    }).handleError((onError){
      return APIResponse<List<PushNotification>>(error: true, errorMessage: "An Error Occurred");
    });
  }



  //update NotificationSeenAt
  static void updateNotificationClicked(String notificationId){

    if(notificationId == null && notificationId.isEmpty){
      return;
    }

    DocumentReference notificationRef = FirebaseInstance().firestore.collection("PushNotification").doc(notificationId);

    notificationRef.update({
      "notificationClicked": FieldValue.increment(1),
    }).then((value){
      print("Updated");
    }).onError((error, stackTrace){
      print(error);
    });

  }


  //update NotificationSeenAt
  static void updateNotificationSeenAt(){
    DocumentReference notificationSeenAtRef = FirebaseInstance().firestore.collection("metadata/userMetadata/NotificationSeenAt").doc(CurrentUserProvider().getUser().uid);

    notificationSeenAtRef.set({
      "notificationSeenAt": DateTime.now(),
    });

  }

  //get NotificationSeenAt
  static Stream<DateTime> getNotificationSeenAt(){
    DocumentReference notificationSeenAtRef = FirebaseInstance().firestore.collection("metadata/userMetadata/NotificationSeenAt").doc(CurrentUserProvider().getUser().uid);

      return notificationSeenAtRef.snapshots().map((DocumentSnapshot snapshot){
        if (snapshot.exists) {
          DateTime dateTime = (snapshot.data() as Map<String, dynamic>)["notificationSeenAt"].toDate();

          return dateTime;
        }else{
          return null;
        }
      }).handleError((Object onError){
        return null;
      });

  }


}