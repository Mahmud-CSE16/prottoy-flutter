
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:meta/meta.dart';

import 'dart:async';

import 'package:timezone/data/latest.dart';
import 'package:timezone/timezone.dart' as t;
import 'package:flutter_native_timezone/flutter_native_timezone.dart';


class NotificationHelper{

  static final notifications = FlutterLocalNotificationsPlugin();


  // notification Initialize
  static notificationsInitialize(){
    final settingsAndroid = AndroidInitializationSettings('logo_transparent');
    final settingsIOS = DarwinInitializationSettings(
      /* onDidReceiveLocalNotification: (id, title, body, payload) =>
            onSelectNotification(payload) */);

    notifications.initialize(
      InitializationSettings(android:settingsAndroid,iOS: settingsIOS),
      /* onSelectNotification: onSelectNotification */);
  }


  /// IconNotification
  static NotificationDetails _iconNotificationDetails() {

    final androidNotificationDetails = AndroidNotificationDetails(
      'big text channel id',
      'big text channel name',
      channelDescription:'big text channel description',
      largeIcon: DrawableResourceAndroidBitmap('logo_transparent'),
      //ongoing: true,
      autoCancel: false,
      priority: Priority.high,
      styleInformation: BigTextStyleInformation('')
    );

    final iOSNotificationDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      subtitle: "Prottoy"
    );

    return NotificationDetails(android:androidNotificationDetails,iOS:iOSNotificationDetails);
  }


  /// show Icon Notification
  static Future showIconNotification({
    @required String title,
    @required String body,
    int id = 0,
  }) async {

    print("show Notification");
    notificationsInitialize();
    notifications.show(id, title, body, _iconNotificationDetails());

  }


  /// show Daily Notification
  static Future showDailyNotification() async{

    if(Platform.isAndroid){

      //8:00 PM = 20
      var scheduledNotificationDateTime = DateTime(0, 0, 0, 20,);
      notificationsInitialize();
      t.TZDateTime tzDateTime = await TimeZone.getTZDateTime(scheduledNotificationDateTime);

      await notifications.zonedSchedule(
        1,
        'Daily Remainder ✍(◔◡◔)',
        'Keep Practicing to improve your knowledge.',
        tzDateTime,
        _iconNotificationDetails(),
        androidAllowWhileIdle: true,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.wallClockTime,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    }

  }


  /// zonedSchedule notification
  static scheduleNotification(String text1,String text2,DateTime dateTime) async{
    if(Platform.isAndroid){
      var scheduledNotificationDateTime = dateTime;

      notificationsInitialize();

      t.TZDateTime tzDateTime = await TimeZone.getTZDateTime(scheduledNotificationDateTime);

      await notifications.zonedSchedule(
          dateTime.minute,
          text1,
          text2,
          tzDateTime,
          _iconNotificationDetails(),
          androidAllowWhileIdle: true,
          uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.wallClockTime
      );
    }
  }

}



class TimeZone {
  factory TimeZone() => _this ?? TimeZone._();

  TimeZone._() {
    initializeTimeZones();
  }
  static TimeZone _this;

  Future<String> getTimeZoneName() async => FlutterNativeTimezone.getLocalTimezone();

  Future<t.Location> getLocation([String timeZoneName]) async {
    if(timeZoneName == null || timeZoneName.isEmpty){
      timeZoneName = await getTimeZoneName();
    }
    return t.getLocation(timeZoneName);
  }


  static Future<t.TZDateTime> getTZDateTime(DateTime dateTime) async{
    final timeZone = TimeZone();
    // The device's timezone.
    String timeZoneName = await timeZone.getTimeZoneName();
    // Find the 'current location'
    final location = await timeZone.getLocation(timeZoneName);
    t.TZDateTime tzDateTime = t.TZDateTime.from(dateTime, location);

    return tzDateTime;
  }
}