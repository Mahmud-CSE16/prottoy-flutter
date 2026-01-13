import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/notification_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/push_notificaton.dart';
import 'package:prottoy/services/notification_services.dart';
import 'package:provider/provider.dart';

class NotificationsPage extends StatefulWidget {
  static const String routeName = "NotificationsPage";
  @override
  _NotificationsPageState createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  ThemeProvider themeProvider;

  int limit = 10;


  @override
  void initState() {
    super.initState();
    NotificationServices.updateNotificationSeenAt();
  }

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 110,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("default"),height: 110, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Container(
                    height: 75,
                    child: FittedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LeftArrowWidget(
                            gradient: AppGradient.getColorGradient("default"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("Notifications", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5,),
          Expanded(
            child: StreamBuilder(
              stream: NotificationServices.getNotifications(limit),
              builder: (context,snapshot){

                APIResponse<List<PushNotification>> apiResponse = snapshot.data;

                if(!snapshot.hasError && apiResponse != null) {
                  List<PushNotification> notifications = apiResponse.data;

                  if(notifications!=null){

                    return ListView.separated(
                      padding: EdgeInsets.only(top: 10,left: 15,right: 15,bottom: 20),
                      separatorBuilder: (context,index)=>SizedBox(height: 15,),
                      itemCount: notifications.length,
                      itemBuilder: (context,index){

                        WidgetsBinding.instance.addPostFrameCallback((_){

                          if(limit<=notifications.length && index==(limit-1)){
                            if(mounted){
                              if(limit<40) setState(() {
                                print(limit);
                                limit+=10;
                              });
                            }
                          }

                        });

                        return NotificationWidget(pushNotification: notifications[index], themeProvider: themeProvider);
                      },
                    );

                  }else{
                    return SizedBox();
                  }

                }else{
                  return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

