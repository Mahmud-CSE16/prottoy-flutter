import 'dart:io';

import 'package:device_info/device_info.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:prottoy/singleton/singletons.dart';


class FirebaseMessagingServices{
  FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;


  void sendTokenToServer(String fcmToken) async{
    print('Token: $fcmToken');

    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    String deviceName="";

    if(Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceName = androidInfo.model;
      print('Running on $deviceName'); // e.g. "Moto G (4)"
    }else{
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceName = iosInfo.utsname.machine;
      print('Running on ${iosInfo.utsname.machine}');
    }

    FirebaseInstance().databaseRef.child("fcm_token/users").child(CurrentUserProvider().getUser().uid).set({
      "device_id":deviceName,
      "isLoggedIn": true,
      "messaging_token" : fcmToken,
    });
    
  }

  saveDeviceToken(){
    if (Platform.isIOS) checkForIosPermission();

    firebaseMessaging.onTokenRefresh.listen(sendTokenToServer);
    firebaseMessaging.getToken().then((value) => sendTokenToServer(value));
  }

  void checkForIosPermission() async{
    await firebaseMessaging.requestPermission(sound: true, badge: true, alert: true);
  }


  //singleton
  static final _instance = FirebaseMessagingServices._internal();

  factory FirebaseMessagingServices(){
    return _instance;
  }

  FirebaseMessagingServices._internal();
}