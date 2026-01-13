import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/local_notifications_helper.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/my_routine.dart';
import 'package:prottoy/singleton/singletons.dart';

class MyRoutineServices {


  // create my routine
  static Future<bool> createMyRoutine(MyRoutine myRoutine) {

    DatabaseReference myRoutinesRef = FirebaseInstance().databaseRef.child("myRoutines/${CurrentUserProvider().getUser().uid}/${DateFormat("dd-MM-yyyy").format(myRoutine.date)}/myRoutines");

    return myRoutinesRef.push().set(myRoutine.toJson()).then((value){

      NotificationHelper.scheduleNotification("Time to Study (${DateFormat.jm().format(myRoutine.startAt)})", "${myRoutine.subject}  |  Chap-${myRoutine.chapterNumber}. ${myRoutine.chapterName}", DateTime(myRoutine.date.year,myRoutine.date.month,myRoutine.date.day,myRoutine.startAt.hour,myRoutine.startAt.minute).subtract(Duration(minutes: 10)));

      return true;
    }).catchError((onError){
      print("Error: $onError");
      return false;
    });

  }

  // create my routine
  static Future<bool> editMyRoutine(MyRoutine myRoutine) {

    DatabaseReference myRoutinesRef = FirebaseInstance().databaseRef.child("myRoutines/${CurrentUserProvider().getUser().uid}/${DateFormat("dd-MM-yyyy").format(myRoutine.date)}/myRoutines/${myRoutine.id}");

    return myRoutinesRef.set(myRoutine.toJson()).then((value){

      NotificationHelper.scheduleNotification("Time to Study (${DateFormat.jm().format(myRoutine.startAt)})", "${myRoutine.subject}  |  Chap-${myRoutine.chapterNumber}. ${myRoutine.chapterName}", DateTime(myRoutine.date.year,myRoutine.date.month,myRoutine.date.day,myRoutine.startAt.hour,myRoutine.startAt.minute).subtract(Duration(minutes: 10)));

      return true;
    }).catchError((onError){
      print("Error: $onError");
      return false;
    });

  }

  
  // delete myRoutine
  static Future<bool> deleteRoutine(MyRoutine myRoutine) async {

    //cancelNotification
    NotificationHelper.notifications.cancel(DateTime(myRoutine.date.year,myRoutine.date.month,myRoutine.date.day,myRoutine.startAt.hour,myRoutine.startAt.minute).subtract(Duration(minutes: 10)).minute);

    DatabaseReference myRoutinesRef = FirebaseInstance().databaseRef.child("myRoutines/${CurrentUserProvider().getUser().uid}/${DateFormat("dd-MM-yyyy").format(myRoutine.date)}/myRoutines/${myRoutine.id}");

    return myRoutinesRef.remove().then((value){
      return true;
    }).catchError((onError){
      print("Error: $onError");
      return false;
    });

  }

  // delete deleteDailyRoutine
  static Future<bool> deleteDailyRoutine(DailyRoutine dailyRoutine) {

    DatabaseReference myDailyRoutinesRef = FirebaseInstance().databaseRef.child("myRoutines/${CurrentUserProvider().getUser().uid}/${DateFormat("dd-MM-yyyy").format(dailyRoutine.date)}");

    return myDailyRoutinesRef.remove().then((value){
      return true;
    }).catchError((onError){
      print("Error: $onError");
      return false;
    });

  }


  //get Routines
  static Stream<APIResponse<List<DailyRoutine>>> getDailyRoutines() {
    DatabaseReference myRoutinesRef = FirebaseInstance().databaseRef.child("myRoutines/${CurrentUserProvider().getUser().uid}");

      return myRoutinesRef.onValue.map((DatabaseEvent event) {
        List<DailyRoutine> dailyRoutines = [];
        Map<String, dynamic> values =  new Map<String, dynamic>.from(event.snapshot.value);


       values.forEach((key, value) {
         DailyRoutine dailyRoutine = DailyRoutine.fromJson(new Map<String, dynamic>.from(value));
         dailyRoutine.id = key;
         dailyRoutine.date = DateFormat("dd-MM-yyyy").parse(key);

         //print(value);
         dailyRoutines.add(dailyRoutine);
       });

      return APIResponse<List<DailyRoutine>>(data: dailyRoutines);

    }).handleError((handleError){
      print("Error $handleError");
      return APIResponse<List<DailyRoutine>>(error: true, errorMessage: "An Error Occurred");
    });
  }
}