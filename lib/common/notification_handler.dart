import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:prottoy/services/notification_services.dart';

class NotificationHandler{
  static final flutterLocalNotificationPlugin = FlutterLocalNotificationsPlugin();
  static BuildContext myContext;

  static void initNotification(BuildContext context){
    myContext = context;

    var initAndroid = AndroidInitializationSettings("@mipmap/ic_launcher");
    var initIOS = DarwinInitializationSettings(
      onDidReceiveLocalNotification: onDidReceiveLocalNotification
    );

    var initSetting = InitializationSettings(android: initAndroid,iOS: initIOS);

    flutterLocalNotificationPlugin.initialize(initSetting,onDidReceiveNotificationResponse: onSelectNotification);
  }


  static Future<void> onSelectNotification(NotificationResponse notificationResponse)async {
    if(notificationResponse != null){
      var notificationData = json.decode(notificationResponse.payload);
      print(notificationData);


      if(notificationData["notification_type"] !=null && notificationData["notification_type"] == "notification"){
        NotificationServices.updateNotificationClicked(notificationData["notification_id"]);
      }

      //MyApp.navKey.currentState.pushNamed(LiveChatPage.routeName);
    }
  }

  static Future onDidReceiveLocalNotification(int id, String title, String body, String payload)async{
    showDialog(context: myContext, builder: (context)=>CupertinoAlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          child: Text("OK"),
          onPressed: ()=> Navigator.of(context,rootNavigator: true).pop(),
        )
      ],
    ));
  }
}