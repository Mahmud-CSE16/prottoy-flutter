import 'dart:convert';
import 'dart:math';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:prottoy/services/notification_services.dart';

import 'notification_handler.dart';

class FirebaseNotifications{
  FirebaseMessaging _messaging;
  BuildContext myContext;


  void setupFirebase(BuildContext context){
    _messaging = FirebaseMessaging.instance;

    if(!kIsWeb) NotificationHandler.initNotification(context);
    firebaseCloudMessageListener(context);
    myContext = context;
  }

  void firebaseCloudMessageListener(BuildContext context)async{
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true
    );

    print("Setting ${settings.authorizationStatus}");

    _messaging.getInitialMessage();
    _messaging.getToken().then((token){
      print("MyToken: $token");
    });

    if(!kIsWeb){
      //Subscribe to topic
      //_messaging.subscribeToTopic("management").whenComplete(() => print("Subscribe Ok"));
      _messaging.subscribeToTopic("all").whenComplete(() => print("Subscribe Ok"));
    }

    //Handle message
    FirebaseMessaging.onMessage.listen((remoteMessage) {
      print("Receive $remoteMessage");

      if(!kIsWeb) {
          showNotification(remoteMessage);
      }else{
        //for web
        showNotificationDialog(myContext, remoteMessage);
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((remoteMessage) {
      print("Receive open app: $remoteMessage");

      if(remoteMessage.data["notification_type"] !=null && remoteMessage.data["notification_type"] == "notification"){
        NotificationServices.updateNotificationClicked(remoteMessage.data["notification_id"]);
      }

      //MyApp.navKey.currentState.pushNamed(LiveChatPage.routeName);
    });
  }


  static void showNotification(RemoteMessage remoteMessage)async{
    var androidChannel = AndroidNotificationDetails(
      "bd.com.prottoy",
      "Notification Channel",
      channelDescription:"Description",
      autoCancel: false,
      ongoing: false,
      importance: Importance.max,
      priority: Priority.high,
    );

    var iosChannel = DarwinNotificationDetails();

    var platForm = NotificationDetails(
      android: androidChannel,
      iOS: iosChannel
    );

    await NotificationHandler.flutterLocalNotificationPlugin.show(
      Random().nextInt(1000),
      remoteMessage.data["title"],
      remoteMessage.data["body"],
      platForm,
      payload: json.encode(remoteMessage.data),
    );
  }


  static void showNotificationDialog(BuildContext context, RemoteMessage remoteMessage){
    showDialog(context: context, builder: (context)=>Material(
      child: CupertinoAlertDialog(
        title: Text(remoteMessage.notification.title),
        content: Text(remoteMessage.notification.body),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            child: Text("OK"),
            onPressed: ()=> Navigator.of(context,rootNavigator: true).pop(),
          )
        ],
      ),
    ));
  }
}